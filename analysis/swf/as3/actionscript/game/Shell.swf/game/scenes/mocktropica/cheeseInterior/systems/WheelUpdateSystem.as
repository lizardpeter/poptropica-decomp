package game.scenes.mocktropica.cheeseInterior.systems
{
   import ash.core.Engine;
   import game.scenes.mocktropica.cheeseInterior.components.Wheel;
   import game.scenes.mocktropica.cheeseInterior.nodes.WheelUpdateNode;
   import game.systems.GameSystem;
   
   public class WheelUpdateSystem extends GameSystem
   {
      
      public function WheelUpdateSystem()
      {
         super(WheelUpdateNode,this.updateNode,this.nodeAdded,this.nodeRemoved);
      }
      
      override public function addToEngine(e:Engine) : void
      {
         super.addToEngine(e);
      }
      
      private function updateNode(node:WheelUpdateNode, time:Number) : void
      {
         var wheel:Wheel = node.wheel;
         if(wheel.omega != 0)
         {
            wheel.omega *= wheel.drag;
            if(Math.abs(wheel.omega) < wheel.minOmega)
            {
               wheel.omega = 0;
               wheel.onWheelStop.dispatch(node.entity,wheel);
            }
            else
            {
               wheel.angle += wheel.omega * time;
            }
         }
         node.spatial.rotation = wheel.angle * 57.29577951308232;
      }
      
      private function nodeAdded(node:WheelUpdateNode) : void
      {
      }
      
      private function nodeRemoved(node:WheelUpdateNode) : void
      {
         node.wheel.onWheelStop.removeAll();
      }
   }
}

