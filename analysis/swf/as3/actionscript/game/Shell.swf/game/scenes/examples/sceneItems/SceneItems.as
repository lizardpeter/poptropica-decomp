package game.scenes.examples.sceneItems
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.creators.scene.SceneItemCreator;
   import game.nodes.hit.ItemHitNode;
   import game.scene.template.ItemGroup;
   import game.scene.template.PlatformerGameScene;
   import game.systems.hit.ItemHitSystem;
   
   public class SceneItems extends PlatformerGameScene
   {
      
      private var _remainingBalls:Number = 5;
      
      public function SceneItems()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/sceneItems/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         var itemHitSystem:ItemHitSystem = super.getSystem(ItemHitSystem) as ItemHitSystem;
         itemHitSystem.gotItem.removeAll();
         itemHitSystem.gotItem.add(handleGotItem);
         removePickedUpBoxes();
         addBalls(super.hitContainer);
      }
      
      public function handleGotItem(item:Entity) : void
      {
         var dialogString:String = null;
         var dialog:Dialog = super.shellApi.player.get(Dialog);
         var itemGroup:ItemGroup = super.getGroupById("itemGroup",this) as ItemGroup;
         var itemID:String = item.get(Id).id;
         if(itemID.indexOf("box") > -1)
         {
            super.shellApi.completeEvent("gotBox_" + itemID);
            dialog.say("I found " + itemID);
         }
         else if(itemID.indexOf("ball") > -1)
         {
            _remainingBalls--;
            if(_remainingBalls == 0)
            {
               dialogString = "Found em all!";
            }
            else if(_remainingBalls == 1)
            {
               dialogString = "One left!";
            }
            else
            {
               dialogString = "There are " + _remainingBalls + " remaining";
            }
            dialog.say(dialogString);
         }
         else
         {
            itemGroup.showAndGetItem(itemID);
         }
      }
      
      public function removePickedUpBoxes() : void
      {
         var event:String = null;
         var node:ItemHitNode = null;
         var itemNodes:NodeList = super.systemManager.getNodeList(ItemHitNode);
         node = itemNodes.head;
         while(node)
         {
            event = "gotBox_" + node.id.id;
            if(super.shellApi.checkEvent(event))
            {
               super.removeEntity(node.entity,true);
            }
            node = node.next;
         }
      }
      
      public function addBalls(container:DisplayObjectContainer) : void
      {
         var clip:DisplayObjectContainer = null;
         var ball:Entity = null;
         var display:Display = null;
         var n:Number = NaN;
         var total:Number = container.numChildren;
         var sceneCreator:SceneItemCreator = new SceneItemCreator();
         for(n = total - 1; n >= 0; )
         {
            clip = container.getChildAt(n) as DisplayObjectContainer;
            if(clip != null)
            {
               if(clip.name.indexOf("ball") > -1)
               {
                  ball = new Entity();
                  ball.add(new Spatial());
                  ball.add(new Sleep());
                  display = new Display(clip);
                  display.isStatic = true;
                  ball.add(display);
                  ball.add(new Id(clip.name));
                  clip.mouseEnabled = false;
                  clip.mouseChildren = false;
                  super.addEntity(ball);
                  sceneCreator.make(ball,new Point(25,100));
               }
            }
            n--;
         }
      }
   }
}

