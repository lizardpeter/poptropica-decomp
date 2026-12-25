package game.scene.template.ads.shared
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.creators.scene.SceneItemCreator;
   import game.data.TimedEvent;
   import game.data.profile.ProfileData;
   import game.scene.template.ads.CollectionGame;
   import game.scenes.custom.questGame.QuestGame;
   import game.systems.hit.ItemHitSystem;
   import game.util.AudioUtils;
   import game.util.SceneUtil;
   
   public class ItemManager
   {
      
      private var _scene:Group;
      
      private var _sceneName:String;
      
      private var _totalItems:int = 0;
      
      private var _itemName:String;
      
      private var _winPhrase:String;
      
      private var _sceneType:DisplayGroup;
      
      private var items:Array = [];
      
      private var _HUD:MovieClip;
      
      public function ItemManager(scene:Group, sceneName:String, itemName:String, sceneType:DisplayGroup, hud:MovieClip = null)
      {
         super();
         _scene = scene;
         _sceneName = sceneName;
         _itemName = itemName;
         _sceneType = sceneType;
         _HUD = hud;
      }
      
      public function setItemName(name:String) : void
      {
         _itemName = name;
      }
      
      public function setWinPhrase(phrase:String) : void
      {
         _winPhrase = phrase;
      }
      
      public function addItems(container:DisplayObjectContainer) : void
      {
         var clip:DisplayObjectContainer = null;
         var item:Entity = null;
         var display:Display = null;
         var n:Number = NaN;
         var i:Number = NaN;
         var hudclip:MovieClip = null;
         var total:Number = container.numChildren;
         var sceneCreator:SceneItemCreator = new SceneItemCreator();
         var items:Array = [];
         for(n = total - 1; n >= 0; n--)
         {
            clip = container.getChildAt(n) as DisplayObjectContainer;
            if(clip != null)
            {
               if(clip.name.indexOf("collect") > -1)
               {
                  if(items)
                  {
                     if(items.indexOf(clip.name) > -1)
                     {
                        container.removeChild(clip);
                        continue;
                     }
                  }
                  item = new Entity();
                  item.add(new Spatial());
                  item.add(new Sleep());
                  display = new Display(clip);
                  display.isStatic = true;
                  item.add(display);
                  item.add(new Id(clip.name));
                  clip.mouseEnabled = false;
                  clip.mouseChildren = false;
                  _scene.addEntity(item);
                  sceneCreator.make(item,new Point(25,100),false);
                  _totalItems++;
                  if(_HUD != null)
                  {
                     for(i = 1; i <= _totalItems; )
                     {
                        hudclip = _HUD.getChildByName("item" + i) as MovieClip;
                        hudclip.gotoAndStop(1);
                        i++;
                     }
                  }
               }
            }
         }
         var itemHitSystem:ItemHitSystem = new ItemHitSystem();
         _scene.addSystem(itemHitSystem,12);
         itemHitSystem.gotItem.add(handleGotItem);
      }
      
      public function handleGotItem(item:Entity) : void
      {
         var itemNumber:String = null;
         var itemSuffix:String = null;
         var hudclip:MovieClip = null;
         var itemText:String = null;
         var timedEvent:TimedEvent = null;
         var dialog:Dialog = _scene.shellApi.player.get(Dialog);
         var active:ProfileData = _scene.shellApi.profileManager.active;
         var itemID:String = item.get(Id).id;
         if(items == null)
         {
            items = [];
         }
         items.push(itemID);
         if(_HUD != null)
         {
            itemNumber = itemID.substr(7,2);
            itemSuffix = itemNumber.substr(itemNumber.length - 1,itemNumber.length);
            if(itemSuffix == "_")
            {
               itemNumber = itemNumber.slice(0,itemNumber.length - 1);
            }
            hudclip = _HUD.getChildByName("item" + itemNumber) as MovieClip;
            hudclip.gotoAndStop(2);
         }
         active.setUserField("items_found",items,_sceneName);
         var itemsRemaining:Number = _totalItems - items.length;
         var itemSound:String = "effects/points_ping_0";
         var pingNumber:uint = 2;
         var pingynessArray:Array = ["d.mp3","c.mp3","b.mp3","a.mp3","e.mp3"];
         var pingyness:int = itemsRemaining / 2;
         if(itemsRemaining == 0 && pingNumber == 4)
         {
            pingyness = 4;
         }
         if(pingNumber < 4 && itemsRemaining > 0 && pingyness < 3)
         {
            pingyness++;
         }
         var soundToPlay:String = itemSound + pingNumber + pingynessArray[pingyness];
         AudioUtils.play(_scene,soundToPlay);
         if(items.length < _totalItems)
         {
            itemText = _itemName + "s";
            if(items.length == _totalItems - 1)
            {
               itemText = _itemName;
            }
            dialog.say(itemsRemaining + " more " + itemText + " to find!");
         }
         else
         {
            dialog.say(_winPhrase);
            if(CollectionGame(_sceneType))
            {
               CollectionGame(_sceneType).stopTimer();
            }
            if(CollectionGame(_sceneType).hasEndMessage())
            {
               timedEvent = new TimedEvent(2.5,1,CollectionGame(_sceneType).triggerEndMessage);
            }
            else
            {
               timedEvent = new TimedEvent(2.5,1,QuestGame(_scene).loadWinPopup);
            }
            SceneUtil.addTimedEvent(_scene,timedEvent);
         }
      }
   }
}

