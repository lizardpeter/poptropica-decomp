package game.systems.motion
{
   import engine.components.Spatial;
   import game.components.entity.Parent;
   import game.components.motion.RotateControl;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.motion.RotateToControlNode;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class RotateToTargetSystem extends GameSystem
   {
      
      public function RotateToTargetSystem()
      {
         super(RotateToControlNode,updateNode);
         super._defaultPriority = 10;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      private function updateNode(param1:RotateToControlNode, param2:Number) : void
      {
         var _loc8_:int = 0;
         var _loc3_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc9_:Spatial = null;
         var _loc10_:Spatial = param1.target.target;
         var _loc13_:RotateControl = param1.rotateControl;
         var _loc4_:Spatial = _loc13_.origin ? _loc13_.origin : param1.spatial;
         if(_loc13_.lock)
         {
            return;
         }
         var _loc11_:Number = param1.spatial.rotation;
         if(isNaN(_loc13_.manualTargetRotation))
         {
            _loc3_ = _loc4_.x;
            _loc5_ = _loc4_.y;
            _loc7_ = _loc10_.x;
            _loc6_ = _loc10_.y;
            if(_loc13_.targetInLocal)
            {
               _loc3_ = super.group.shellApi.sceneToGlobal(_loc3_,"x");
               _loc5_ = super.group.shellApi.sceneToGlobal(_loc5_,"y");
            }
            else if(_loc13_.originInLocal)
            {
               _loc7_ = super.group.shellApi.sceneToGlobal(_loc7_,"x");
               _loc6_ = super.group.shellApi.sceneToGlobal(_loc6_,"y");
            }
            if(_loc13_.fromTargetToOrigin)
            {
               _loc8_ = GeomUtils.degreesBetween(_loc7_,_loc6_,_loc3_,_loc5_);
            }
            else
            {
               _loc8_ = GeomUtils.degreesBetween(_loc3_,_loc5_,_loc7_,_loc6_);
            }
            _loc8_ = checkLimits(_loc13_,_loc8_);
         }
         else
         {
            _loc8_ = _loc13_.manualTargetRotation;
         }
         if(_loc4_.scaleX < 0)
         {
            _loc8_ = 180 - _loc8_;
         }
         param1.spatial.rotation = _loc8_;
         if(_loc13_.velocity || _loc13_.ease)
         {
            _loc12_ = _loc11_ - _loc8_;
            if(Math.abs(_loc12_) > 0)
            {
               if(_loc12_ < -180)
               {
                  param1.spatial.rotation = _loc11_ + 360;
                  _loc12_ += 360;
               }
               else if(_loc12_ >= 180)
               {
                  param1.spatial.rotation = _loc11_ - 360;
                  _loc12_ -= 360;
               }
               if(_loc13_.velocity)
               {
                  if(_loc12_ > _loc13_.velocity * param2)
                  {
                     param1.spatial.rotation = _loc11_ - _loc13_.velocity * param2;
                  }
                  else if(_loc12_ < -_loc13_.velocity * param2)
                  {
                     param1.spatial.rotation = _loc11_ + _loc13_.velocity * param2;
                  }
                  else
                  {
                     param1.spatial.rotation = _loc8_;
                  }
               }
               else if(_loc13_.ease)
               {
                  if(Math.abs(_loc12_) > _loc13_.ease)
                  {
                     param1.spatial.rotation = _loc11_ - _loc12_ * _loc13_.ease;
                  }
                  else
                  {
                     param1.spatial.rotation = _loc8_;
                  }
               }
            }
         }
         if(param1.rotateControl.syncHorizontalFlipping)
         {
            _loc9_ = param1.entity.get(Parent).parent.get(Spatial);
            if(_loc9_.rotation < -90 || _loc9_.rotation > 90)
            {
               param1.spatial.scaleX = -1;
               param1.spatial.rotation = -_loc8_;
            }
            else
            {
               param1.spatial.scaleX = 1;
            }
         }
      }
      
      private function checkLimits(param1:RotateControl, param2:Number) : Number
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

