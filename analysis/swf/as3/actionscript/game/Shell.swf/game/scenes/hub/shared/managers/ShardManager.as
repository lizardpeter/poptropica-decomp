package game.scenes.hub.shared.managers
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.creators.scene.SceneItemCreator;
   import game.data.profile.ProfileData;
   import game.systems.hit.ItemHitSystem;
   import game.util.AudioUtils;
   
   public class ShardManager
   {
      
      private const SHARDS_FIELD:String = "shards_found";
      
      private const SHARD_ID:String = "shard";
      
      private var _shardsFound:Number = 8;
      
      private const TOTAL_SHARDS:int = 8;
      
      private var _scene:Scene;
      
      private var _shards:Array;
      
      public function ShardManager(scene:Scene)
      {
         super();
         _scene = scene;
      }
      
      public function addShards(container:DisplayObjectContainer) : void
      {
         _scene.shellApi.getUserField("shards_found",_scene.shellApi.island,Command.create(setupShards,container));
      }
      
      public function setupShards(shards:Array, container:DisplayObjectContainer) : void
      {
         var n:Number = NaN;
         var clip:DisplayObjectContainer = null;
         var shard:Entity = null;
         var display:Display = null;
         _shards = shards;
         if(!_shards)
         {
            _shards = [];
            _scene.shellApi.setUserField("shards_found",_shards,_scene.shellApi.island,true);
         }
         var sceneCreator:SceneItemCreator = new SceneItemCreator();
         for(n = container.numChildren - 1; n >= 0; n--)
         {
            clip = container.getChildAt(n) as DisplayObjectContainer;
            if(clip != null)
            {
               if(clip.name.indexOf("shard") > -1)
               {
                  if(_shards)
                  {
                     if(_shards.indexOf(clip.name) > -1)
                     {
                        container.removeChild(clip);
                        continue;
                     }
                  }
                  shard = new Entity();
                  shard.add(new Spatial());
                  shard.add(new Sleep());
                  display = new Display(clip);
                  display.isStatic = true;
                  shard.add(display);
                  shard.add(new Id(clip.name));
                  clip.mouseEnabled = false;
                  clip.mouseChildren = false;
                  _scene.addEntity(shard);
                  sceneCreator.make(shard,new Point(25,100),false);
               }
            }
         }
         var itemHitSystem:ItemHitSystem = _scene.getSystem(ItemHitSystem) as ItemHitSystem;
         if(itemHitSystem == null)
         {
            itemHitSystem = new ItemHitSystem();
            _scene.addSystem(itemHitSystem,12);
         }
         itemHitSystem.gotItem.add(handleGotItem);
      }
      
      public function handleGotItem(item:Entity) : void
      {
         var shardsRemaining:Number = NaN;
         var shardSound:String = null;
         var pingNumber:uint = 0;
         var pingynessArray:Array = null;
         var pingyness:int = 0;
         var soundToPlay:String = null;
         var shardText:String = null;
         var dialog:Dialog = _scene.shellApi.player.get(Dialog);
         var active:ProfileData = _scene.shellApi.profileManager.active;
         var itemID:String = item.get(Id).id;
         if(itemID.indexOf("shard") != -1)
         {
            if(_shards.length == 0)
            {
               _scene.shellApi.getItem("medal_shard_pieces","hub",true);
            }
            _shards.push(itemID);
            _scene.shellApi.setUserField("shards_found",_shards,_scene.shellApi.island,true);
            shardsRemaining = 8 - _shards.length;
            shardSound = "effects/points_ping_0";
            pingNumber = 2;
            pingynessArray = ["d.mp3","c.mp3","b.mp3","a.mp3","e.mp3"];
            pingyness = shardsRemaining / 2;
            if(shardsRemaining == 0 && pingNumber == 4)
            {
               pingyness = 4;
            }
            if(pingNumber < 4 && shardsRemaining > 0 && pingyness < 3)
            {
               pingyness++;
            }
            soundToPlay = shardSound + pingNumber + pingynessArray[pingyness];
            AudioUtils.play(_scene,soundToPlay);
            _scene.shellApi.track("ShardFound",_shards.length);
            if(_shards.length < 8)
            {
               shardText = "shards";
               if(_shards.length == 8 - 1)
               {
                  shardText = "shard";
               }
               dialog.say(shardsRemaining + " more " + shardText + " to find!");
            }
            else
            {
               _scene.shellApi.triggerEvent("found_all_shards",true);
            }
         }
      }
   }
}

