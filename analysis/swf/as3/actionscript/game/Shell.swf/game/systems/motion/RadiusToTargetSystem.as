package game.systems.motion
{
   import ash.tools.ListIteratingSystem;
   import engine.components.Spatial;
   import game.components.motion.RadiusControl;
   import game.nodes.motion.RadiusToControlNode;
   import game.util.GeomUtils;
   
   public class RadiusToTargetSystem extends ListIteratingSystem
   {
      
      public function RadiusToTargetSystem()
      {
         super(RadiusToControlNode,updateNode);
         super._defaultPriority = 10;
      }
      
      private function updateNode(param1:RadiusToControlNode, param2:Number) : void
      {
         var _loc7_:Spatial = param1.target.target;
         var _loc3_:RadiusControl = param1.radiusControl;
         var _loc4_:Number = _loc3_.center.x;
         var _loc5_:Number = _loc3_.center.y;
         if(_loc3_.cameraOffset)
         {
            _loc4_ = super.group.shellApi.sceneToGlobal(_loc4_,"x");
            _loc5_ = super.group.shellApi.sceneToGlobal(_loc5_,"y");
         }
         var _loc6_:Number = GeomUtils.degreesBetween(_loc7_.x,_loc7_.y,_loc4_,_loc5_);
         _loc6_ = GeomUtils.degreeToRadian(checkLimits(_loc3_,_loc6_));
         param1.spatial.x = _loc3_.center.x + Math.cos(_loc6_) * _loc3_.radius;
         param1.spatial.y = _loc3_.center.y + Math.sin(_loc6_) * _loc3_.radius;
      }
      
      private function checkLimits(param1:RadiusControl, param2:Number) : Number
      {
         if(param1.rotationRange)
         {
            if(param2 < param1.rotationRange.x)
            {
               return param1.rotationRange.x;
            }
            if(param2 > param1.rotationRange.y)
            {
               return param1.rotationRange.y;
            }
         }
         return param2;
      }
   }
}

