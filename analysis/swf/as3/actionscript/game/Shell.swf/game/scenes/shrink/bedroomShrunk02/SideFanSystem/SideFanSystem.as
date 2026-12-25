package game.scenes.shrink.bedroomShrunk02.SideFanSystem
{
   import engine.components.Display;
   import engine.components.Spatial;
   import game.systems.GameSystem;
   
   public class SideFanSystem extends GameSystem
   {
      
      public function SideFanSystem()
      {
         super(SideFanNode,updateNode);
      }
      
      public function updateNode(node:SideFanNode, time:Number) : void
      {
         var i:int = 0;
         var bladeRotation:Number = NaN;
         var sideDisplay:Display = null;
         var topDisplay:Display = null;
         var sideSpatial:Spatial = null;
         var topSpatial:Spatial = null;
         if(node.fan.sideViewOfBlades.length == 0 || node.fan.topViewOfBlades.length == 0)
         {
            return;
         }
         node.fan.speed *= node.fan.dampening;
         node.fan.rotation += time * node.fan.speed * 3.141592653589793 / 180;
         if(node.fan.rotation > 3.141592653589793 * 2)
         {
            node.fan.rotation -= 3.141592653589793 * 2;
         }
         var angleDifference:Number = 3.141592653589793 * 2 / node.fan.sideViewOfBlades.length;
         for(i = 0; i < node.fan.sideViewOfBlades.length; )
         {
            bladeRotation = node.fan.rotation + angleDifference * i;
            if(bladeRotation > 3.141592653589793 * 2)
            {
               bladeRotation -= 3.141592653589793 * 2;
            }
            sideDisplay = node.fan.sideViewOfBlades[i].display;
            topDisplay = node.fan.topViewOfBlades[i].display;
            if(bladeRotation <= 3.141592653589793)
            {
               sideDisplay.moveToBack();
               topDisplay.moveToBack();
            }
            else
            {
               sideDisplay.moveToFront();
               topDisplay.moveToFront();
            }
            sideSpatial = node.fan.sideViewOfBlades[i].spatial;
            topSpatial = node.fan.topViewOfBlades[i].spatial;
            sideSpatial.y = node.spatial.y - Math.cos(bladeRotation) * node.fan.focalRadius;
            sideSpatial.scaleY = Math.cos(bladeRotation);
            topSpatial.y = node.spatial.y - Math.cos(bladeRotation) * node.fan.focalRadius - Math.cos(bladeRotation) * node.fan.bladeLength;
            topSpatial.scaleY = Math.sin(bladeRotation);
            sideDisplay.alpha = Math.abs(Math.cos(bladeRotation));
            topDisplay.alpha = -Math.sin(bladeRotation);
            i++;
         }
         if(!node.fan.on)
         {
            return;
         }
         node.fan.speed += node.fan.acc;
         if(node.fan.speed > node.fan.maxFanSpeed)
         {
            node.fan.speed = node.fan.maxFanSpeed;
         }
      }
   }
}

