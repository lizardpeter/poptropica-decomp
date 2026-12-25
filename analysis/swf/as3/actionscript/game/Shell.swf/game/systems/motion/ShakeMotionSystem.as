package game.systems.motion
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import flash.geom.Point;
   import game.components.motion.ShakeMotion;
   import game.nodes.motion.ShakeMotionNode;
   
   public class ShakeMotionSystem extends ListIteratingSystem
   {
      
      private const ANIMATION_SPEED:Number = 0.032;
      
      public function ShakeMotionSystem()
      {
         super(ShakeMotionNode,updateNode);
         super._defaultPriority = 10;
      }
      
      private function updateNode(param1:ShakeMotionNode, param2:Number) : void
      {
         var _loc4_:Point = null;
         var _loc3_:ShakeMotion = param1.shakeMotion;
         if(_loc3_.active)
         {
            if(_loc3_.counter > 0)
            {
               _loc3_.counter -= param2;
            }
            else
            {
               _loc4_ = _loc3_.shakeZone.getLocation();
               param1.spatialAddition.x = _loc4_.x;
               param1.spatialAddition.y = _loc4_.y;
               _loc3_.counter = isNaN(_loc3_.speed) ? 0.032 : _loc3_.speed;
            }
         }
      }
      
      public function configEntity(param1:Entity) : void
      {
         if(!param1.get(ShakeMotion))
         {
            param1.add(new ShakeMotion());
         }
         if(!param1.get(SpatialAddition))
         {
            param1.add(new SpatialAddition());
         }
         if(!param1.get(Spatial))
         {
            param1.add(new Spatial());
         }
      }
   }
}

