package engine.systems
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.nodes.MotionNode;
   import flash.geom.Point;
   import game.data.motion.time.FixedTimestep;
   import game.util.EntityUtils;
   
   public class MotionSystem extends System
   {
      
      private var _nodes:NodeList;
      
      public function MotionSystem()
      {
         super();
         super._defaultPriority = 10;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(MotionNode);
      }
      
      override public function update(param1:Number) : void
      {
         var _loc19_:MotionNode = null;
         var _loc21_:Spatial = null;
         var _loc9_:Motion = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc11_:Number = 0;
         var _loc14_:Number = 0;
         _loc19_ = _nodes.head;
         while(_loc19_)
         {
            if(!(EntityUtils.sleeping(_loc19_.entity) || _loc19_.motion.pause))
            {
               _loc21_ = _loc19_.spatial;
               _loc9_ = _loc19_.motion;
               _loc9_.previousX = _loc9_.x;
               _loc9_.previousY = _loc9_.y;
               _loc9_.previousRotation = _loc9_.rotation;
               _loc9_.lastVelocity.x = _loc9_.velocity.x;
               _loc9_.lastVelocity.y = _loc9_.velocity.y;
               if(_loc21_._updateX)
               {
                  _loc9_.previousX = _loc9_._x = _loc21_.x;
                  _loc21_._updateX = false;
               }
               if(_loc21_._updateY)
               {
                  _loc9_.previousY = _loc9_._y = _loc21_.y;
                  _loc21_._updateY = false;
               }
               if(_loc21_._updateRotation)
               {
                  _loc9_.previousRotation = _loc9_._rotation = _loc21_.rotation;
                  _loc21_._updateRotation = false;
               }
               _loc20_ = NaN;
               _loc3_ = _loc9_.acceleration.x;
               _loc2_ = _loc9_.acceleration.y;
               if(_loc9_.parentAcceleration != null)
               {
                  _loc3_ += _loc9_.parentMotionFactor * _loc9_.parentAcceleration.x;
                  _loc2_ += _loc9_.parentMotionFactor * _loc9_.parentAcceleration.y;
               }
               _loc11_ = _loc9_.velocity.x + (_loc9_.previousAcceleration.x + _loc3_) * 0.5 * param1;
               _loc14_ = _loc9_.velocity.y + (_loc9_.previousAcceleration.y + _loc2_) * 0.5 * param1;
               _loc9_.previousAcceleration.x = _loc3_;
               _loc9_.previousAcceleration.y = _loc2_;
               if(Math.abs(_loc3_) > 0)
               {
                  _loc12_ = 0;
               }
               else
               {
                  _loc12_ = _loc9_.minVelocity.x;
               }
               if(Math.abs(_loc2_) > 0)
               {
                  _loc10_ = 0;
               }
               else
               {
                  _loc10_ = _loc9_.minVelocity.y;
               }
               _loc13_ = _loc9_.maxVelocity.x;
               _loc8_ = _loc9_.maxVelocity.y;
               if(_loc9_._updateRotationMotion)
               {
                  if(_loc9_.rotationAcceleration != 0)
                  {
                     _loc4_ = _loc9_.rotationVelocity + _loc9_.rotationAcceleration * param1;
                     _loc4_ = checkBounds(_loc4_,_loc9_.rotationMinVelocity,_loc9_.rotationMaxVelocity);
                  }
                  else
                  {
                     _loc4_ = _loc9_.rotationVelocity;
                  }
                  if(_loc9_.rotationFriction != 0)
                  {
                     _loc16_ = _loc9_.rotationFriction * param1;
                     if(_loc4_ > _loc16_)
                     {
                        _loc4_ -= _loc16_;
                     }
                     else if(_loc4_ < -_loc16_)
                     {
                        _loc4_ += _loc16_;
                     }
                     else
                     {
                        _loc4_ = 0;
                     }
                  }
                  if(_loc9_.parentRotationVelocity != 0)
                  {
                     _loc20_ = (_loc9_.rotationVelocity + _loc4_) * 0.5 * param1 + _loc9_.parentMotionFactor * _loc9_.parentRotationVelocity * param1;
                  }
                  else
                  {
                     _loc20_ = (_loc9_.rotationVelocity + _loc4_) * 0.5 * param1;
                  }
                  _loc9_.rotationVelocity = _loc4_;
                  if(_loc4_ == 0)
                  {
                     _loc9_._updateRotationMotion = false;
                  }
               }
               _loc6_ = checkBounds(_loc11_,_loc12_,_loc13_);
               _loc15_ = checkBounds(_loc14_,_loc10_,_loc8_);
               _loc9_.velocity.x = _loc6_;
               _loc9_.velocity.y = _loc15_;
               if(_loc9_.parentVelocity != null)
               {
                  _loc6_ += _loc9_.parentMotionFactor * _loc9_.parentVelocity.x;
                  _loc15_ += _loc9_.parentMotionFactor * _loc9_.parentVelocity.y;
               }
               _loc17_ = _loc6_ * param1;
               _loc18_ = _loc15_ * param1;
               _loc9_.totalVelocity.x = _loc6_;
               _loc9_.totalVelocity.y = _loc15_;
               _loc9_.x += _loc17_;
               _loc9_.y += _loc18_;
               if(!isNaN(_loc20_) && _loc20_ != 0)
               {
                  _loc9_.rotation += _loc20_;
               }
               if(_loc9_.velocity.x != 0 || _loc9_.velocity.y != 0)
               {
                  _loc5_ = 0;
                  _loc7_ = 0;
                  if(_loc9_.friction.length != 0)
                  {
                     _loc5_ = _loc9_.friction.x;
                     _loc7_ = _loc9_.friction.y;
                  }
                  if(_loc9_.parentFriction != null)
                  {
                     _loc5_ += _loc9_.parentFriction.x;
                     _loc7_ += _loc9_.parentFriction.y;
                  }
                  if(_loc5_ != 0 || _loc7_ != 0)
                  {
                     if(_loc5_ == _loc7_)
                     {
                        applyUniformFriction(_loc5_ * param1,_loc9_.velocity);
                     }
                     else
                     {
                        if(_loc5_ != 0)
                        {
                           _loc9_.velocity.x = applyFriction(_loc5_ * param1,_loc11_);
                        }
                        if(_loc7_ != 0)
                        {
                           _loc9_.velocity.y = applyFriction(_loc7_ * param1,_loc14_);
                        }
                     }
                  }
               }
               _loc9_.parentRotationVelocity = 0;
               _loc9_.parentAcceleration = null;
               _loc9_.parentVelocity = null;
               _loc9_.parentFriction = null;
            }
            _loc19_ = _loc19_.next;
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
         param1.releaseNodeList(MotionNode);
         _nodes = null;
      }
   }
}

