package game.systems.entity
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import flash.geom.Point;
   import game.components.entity.MotionMaster;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.MotionMasterNode;
   import game.systems.GameSystem;
   
   public class MotionMasterSystem extends GameSystem
   {
      
      private var _nodes:NodeList;
      
      public function MotionMasterSystem()
      {
         super(MotionMasterNode,updateNode,nodeAdded);
         super._defaultPriority = 10;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(MotionMasterNode);
         super.addToEngine(systemManager);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      private function nodeAdded(param1:MotionMasterNode) : void
      {
      }
      
      public function updateNode(param1:MotionMasterNode, param2:Number) : void
      {
         var _loc20_:MotionMaster = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc11_:Number = 0;
         var _loc14_:Number = 0;
         if(!param1.motionMaster.pause && param1.motionMaster.active)
         {
            _loc20_ = param1.motionMaster;
            _loc20_.previousRotation = _loc20_.rotation;
            _loc19_ = NaN;
            _loc4_ = _loc20_.acceleration.x;
            _loc3_ = _loc20_.acceleration.y;
            if(_loc20_.parentAcceleration != null)
            {
               _loc4_ += _loc20_.parentMotionFactor * _loc20_.parentAcceleration.x;
               _loc3_ += _loc20_.parentMotionFactor * _loc20_.parentAcceleration.y;
            }
            _loc11_ = _loc20_.velocity.x + (_loc20_.previousAcceleration.x + _loc4_) * 0.5 * param2;
            _loc14_ = _loc20_.velocity.y + (_loc20_.previousAcceleration.y + _loc3_) * 0.5 * param2;
            _loc20_.previousAcceleration.x = _loc4_;
            _loc20_.previousAcceleration.y = _loc3_;
            if(Math.abs(_loc4_) > 0)
            {
               _loc12_ = 0;
            }
            else
            {
               _loc12_ = _loc20_.minVelocity.x;
            }
            if(Math.abs(_loc3_) > 0)
            {
               _loc10_ = 0;
            }
            else
            {
               _loc10_ = _loc20_.minVelocity.y;
            }
            _loc13_ = _loc20_.maxVelocity.x;
            _loc9_ = _loc20_.maxVelocity.y;
            if(_loc20_._updateRotationMotion)
            {
               if(_loc20_.rotationAcceleration != 0)
               {
                  _loc5_ = _loc20_.rotationVelocity + _loc20_.rotationAcceleration * param2;
                  _loc5_ = checkBounds(_loc5_,_loc20_.rotationMinVelocity,_loc20_.rotationMaxVelocity);
               }
               else
               {
                  _loc5_ = _loc20_.rotationVelocity;
               }
               if(_loc20_.rotationFriction != 0)
               {
                  _loc16_ = _loc20_.rotationFriction * param2;
                  if(_loc5_ > _loc16_)
                  {
                     _loc5_ -= _loc16_;
                  }
                  else if(_loc5_ < -_loc16_)
                  {
                     _loc5_ += _loc16_;
                  }
                  else
                  {
                     _loc5_ = 0;
                  }
               }
               if(_loc20_.parentRotationVelocity != 0)
               {
                  _loc19_ = (_loc20_.rotationVelocity + _loc5_) * 0.5 * param2 + _loc20_.parentMotionFactor * _loc20_.parentRotationVelocity * param2;
               }
               else
               {
                  _loc19_ = (_loc20_.rotationVelocity + _loc5_) * 0.5 * param2;
               }
               _loc20_.rotationVelocity = _loc5_;
               if(_loc5_ == 0)
               {
                  _loc20_._updateRotationMotion = false;
               }
            }
            _loc7_ = checkBounds(_loc11_,_loc12_,_loc13_);
            _loc15_ = checkBounds(_loc14_,_loc10_,_loc9_);
            _loc20_.velocity.x = _loc7_;
            _loc20_.velocity.y = _loc15_;
            if(_loc20_.parentVelocity != null)
            {
               _loc7_ += _loc20_.parentMotionFactor * _loc20_.parentVelocity.x;
               _loc15_ += _loc20_.parentMotionFactor * _loc20_.parentVelocity.y;
            }
            _loc17_ = _loc7_ * param2;
            _loc18_ = _loc15_ * param2;
            _loc20_.totalVelocity.x = _loc7_;
            _loc20_.totalVelocity.y = _loc15_;
            _loc20_.distanceX = _loc20_._distanceX + _loc17_;
            _loc20_.distanceY = _loc20_._distanceY + _loc18_;
            if(_loc20_.progressDisplayX)
            {
               _loc20_.progressDisplayX.width = _loc20_.distanceX / _loc20_.goalDistance * _loc20_.progressLength;
            }
            else if(_loc20_.progressDisplayY)
            {
               _loc20_.progressDisplayY.height = _loc20_.distanceY / _loc20_.goalDistance * _loc20_.progressLength;
            }
            if(!isNaN(_loc19_) && _loc19_ != 0)
            {
               _loc20_.rotation += _loc19_;
            }
            if(_loc20_.velocity.x != 0 || _loc20_.velocity.y != 0)
            {
               _loc6_ = 0;
               _loc8_ = 0;
               if(_loc20_.friction != null)
               {
                  _loc6_ = _loc20_.friction.x;
                  _loc8_ = _loc20_.friction.y;
               }
               if(_loc20_.parentFriction != null)
               {
                  _loc6_ += _loc20_.parentFriction.x;
                  _loc8_ += _loc20_.parentFriction.y;
               }
               if(_loc6_ != 0 || _loc8_ != 0)
               {
                  if(_loc6_ == _loc8_)
                  {
                     applyUniformFriction(_loc6_ * param2,_loc20_.velocity);
                  }
                  else
                  {
                     if(_loc6_ != 0)
                     {
                        _loc20_.velocity.x = applyFriction(_loc6_ * param2,_loc11_);
                     }
                     if(_loc8_ != 0)
                     {
                        _loc20_.velocity.y = applyFriction(_loc8_ * param2,_loc14_);
                     }
                  }
               }
            }
            _loc20_.parentMotionFactor = 1;
            _loc20_.parentRotationVelocity = 0;
            _loc20_.parentAcceleration = null;
            _loc20_.parentVelocity = null;
            _loc20_.parentFriction = null;
         }
      }
      
      private function applyFriction(param1:Number, param2:Number) : Number
      {
         if(param2 > param1)
         {
            param2 -= param1;
         }
         else if(param2 < -param1)
         {
            param2 += param1;
         }
         else
         {
            param2 = 0;
         }
         return param2;
      }
      
      private function applyUniformFriction(param1:Number, param2:Point) : Point
      {
         var _loc4_:Number = Math.sqrt(param2.x * param2.x + param2.y * param2.y);
         var _loc3_:Number = Math.atan2(param2.y,param2.x);
         if(_loc4_ > param1)
         {
            _loc4_ -= param1;
            param2.x = Math.cos(_loc3_) * _loc4_;
            param2.y = Math.sin(_loc3_) * _loc4_;
         }
         else
         {
            param2.x = 0;
            param2.y = 0;
         }
         return param2;
      }
      
      private function checkBounds(param1:Number, param2:Number, param3:Number) : Number
      {
         if(Math.abs(param1) > param3)
         {
            if(param1 > param3)
            {
               param1 = param3;
            }
            else if(param1 < -param3)
            {
               param1 = -param3;
            }
         }
         else if(Math.abs(param1) < param2)
         {
            param1 = 0;
         }
         return param1;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(MotionMasterNode);
         _nodes = null;
      }
   }
}

