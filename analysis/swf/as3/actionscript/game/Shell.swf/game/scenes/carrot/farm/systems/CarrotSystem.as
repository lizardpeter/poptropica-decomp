package game.scenes.carrot.farm.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Id;
   import engine.components.Spatial;
   import game.components.timeline.Timeline;
   import game.nodes.entity.collider.PlatformCollisionNode;
   import game.scenes.carrot.farm.nodes.CarrotNode;
   import org.osflash.signals.Signal;
   
   public class CarrotSystem extends System
   {
      
      public var _pulled:Signal;
      
      private var _nodes:NodeList;
      
      private var _player:NodeList;
      
      public function CarrotSystem()
      {
         super();
         _pulled = new Signal();
         super._defaultPriority = 2;
      }
      
      override public function addToEngine(systemsManager:Engine) : void
      {
         _nodes = systemsManager.getNodeList(CarrotNode);
         _player = systemManager.getNodeList(PlatformCollisionNode);
         _pulled = new Signal(String);
      }
      
      override public function update(time:Number) : void
      {
         var node:PlatformCollisionNode = null;
         var carrot:CarrotNode = null;
         var charSpatial:Spatial = null;
         var carrotSpatial:Spatial = null;
         var timeline:Timeline = null;
         node = _player.head;
         while(node)
         {
            charSpatial = node.entity.get(Spatial);
            carrot = _nodes.head;
            while(carrot)
            {
               carrotSpatial = carrot.spatial;
               timeline = carrot.timeline;
               if(Math.abs(charSpatial.x - carrotSpatial.x) < 200)
               {
                  if(!carrot.carrot.playing)
                  {
                     timeline.gotoAndPlay(1);
                     carrot.carrot.playing = true;
                  }
                  else if(timeline.currentIndex == 25)
                  {
                     _pulled.dispatch(Id(carrot.entity.get(Id)).id);
                  }
               }
               carrot = carrot.next;
            }
            node = node.next;
         }
      }
      
      override public function removeFromEngine(systemsManager:Engine) : void
      {
         systemsManager.releaseNodeList(CarrotNode);
         _nodes = null;
         _player = null;
      }
   }
}

