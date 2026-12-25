package game.systems.entity.character
{
   import ash.core.Entity;
   import engine.components.Motion;
   import flash.geom.Point;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionTarget;
   import game.components.motion.Spring;
   import game.data.motion.time.FixedTimestep;
   import game.nodes.entity.character.CharacterMovementNode;
   import game.systems.GameSystem;
   import game.util.CharUtils;
   import game.util.GeomUtils;
   import game.util.PlatformUtils;
   import game.util.Utils;
   
   public class CharacterMovementSystem extends GameSystem
   {
      
      private var _touchControls:Boolean = false;
      
      protected const ROTATION_OFFSET:int = 30;
      
      public function CharacterMovementSystem()
      {
         super(CharacterMovementNode,updateNode);
         super._defaultPriority = 10;
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         _touchControls = PlatformUtils.isMobileOS;
      }
      
      private function updateNode(param1:CharacterMovementNode, param2:Number) : void
      {
         var _loc3_:String = null;
         if(param1.charMovement.active)
         {
            _loc3_ = param1.charMovement.state;
            if(!param1.motion.pause)
            {
               switch(_loc3_)
               {
                  case "ground":
                     moveGround(param1);
                     moveGroundFriction(param1);
                     break;
                  case "ground_friction":
                     moveGroundFriction(param1);
                     break;
                  case "air":
                     moveAir(param1);
                     break;
                  case "climb":
                     moveClimb(param1);
                     break;
                  case "dive":
                     if(_touchControls)
                     {
                        moveWaterTouch(param1);
                     }
                     else
                     {
                        moveWater(param1);
                     }
               }
               if(param1.charMotionControl.directionByVelocity && !param1.charMotionControl.ignoreVelocityDirection)
               {
                  updateDirectionByVelocity(param1);
               }
               if(param1.charMovement.adjustHeadWithVelocity)
               {
                  applyHeadOffset(param1);
               }
            }
         }
         if(!param1.motion.pause)
         {
            updateSpin(param1,param2);
         }
      }
      
      private function updateSpin(param1:CharacterMovementNode, param2:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc3_:Motion = param1.motion;
         var _loc5_:CharacterMotionControl = param1.charMotionControl;
         if(_loc5_.spinning)
         {
            _loc4_ = Math.max(Math.abs(param1.motion.velocity.x) / _loc5_.spinSpeedAdjust,1);
            _loc7_ = _loc5_.spinSpeed;
            _loc6_ = _loc7_ * _loc4_ * Utils.getCharge(param1.spatial.scaleX);
            _loc3_.rotationVelocity = -_loc6_;
            if(_loc5_.spinCount > 0)
            {
               if(Math.abs(_loc3_.rotation) / 180 >= _loc5_.spinCount)
               {
                  _loc5_.spinEnd = true;
                  _loc5_.spinCount = 0;
               }
            }
            if(_loc5_.spinEnd)
            {
               if(Math.abs(_loc3_.rotation % 360) < Math.abs(_loc6_) * param2 * 1.5)
               {
                  _loc3_.rotation = 0;
                  _loc3_.rotationVelocity = 0;
                  _loc5_.spinning = false;
                  _loc5_.spinEnd = false;
                  _loc5_.spinCount = 0;
               }
            }
         }
      }
      
      private function applyHeadOffset(param1:CharacterMovementNode) : void
      {
         var _loc2_:Spring = null;
         var _loc4_:CharacterMotionControl = null;
         var _loc3_:Entity = CharUtils.getJoint(param1.entity,"head");
         if(_loc3_)
         {
            _loc2_ = _loc3_.get(Spring);
            _loc4_ = param1.charMotionControl;
            if(param1.motion.velocity.x != 0)
            {
               _loc2_.offsetXOffset = -_loc4_.headOffsetMax * Math.min(Math.abs(param1.motion.velocity.x) / _loc4_.maxVelocityX,1);
            }
            else
            {
               _loc2_.offsetXOffset = 0;
            }
         }
      }
      
      private function updateDirectionByVelocity(param1:CharacterMovementNode) : void
      {
         if(param1.motion.velocity.x > 0)
         {
            if(param1.spatial.scaleX > 0)
            {
               param1.spatial.scaleX *= -1;
            }
         }
         else if(param1.motion.velocity.x < 0)
         {
            if(param1.spatial.scaleX < 0)
            {
               param1.spatial.scaleX *= -1;
            }
         }
      }
      
      private function moveGround(param1:CharacterMovementNode) : void
      {
         var _loc4_:MotionControl = param1.motionControl;
         var _loc5_:CharacterMotionControl = param1.charMotionControl;
         var _loc3_:Motion = param1.motion;
         var _loc6_:MotionTarget = param1.motionTarget;
         var _loc2_:Number = 0;
         if(_loc4_.moveToTarget)
         {
            if(_loc6_.targetDeltaX > param1.charMotionControl.inputDeadzoneX)
            {
               _loc2_ = Math.min(_loc6_.targetDeltaX / param1.charMotionControl.moveFactorX,1);
            }
            else if(_loc6_.targetDeltaX < -param1.charMotionControl.inputDeadzoneX)
            {
               _loc2_ = Math.max(_loc6_.targetDeltaX / param1.charMotionControl.moveFactorX,-1);
            }
            _loc3_.maxVelocity.x = _loc5_.maxVelocityX * Math.max(0.5,Math.abs(_loc2_));
            if(_loc2_ > 0 && _loc3_.velocity.x < 0 || _loc2_ < 0 && _loc3_.velocity.x > 0)
            {
               _loc3_.velocity.x *= _loc5_.velocityDampen;
            }
            else if(Math.abs(_loc3_.velocity.x) < _loc5_.minRunVelocity)
            {
               if(_loc3_.velocity.x <= 0 && _loc2_ < 0)
               {
                  _loc3_.velocity.x = -_loc5_.minRunVelocity;
               }
               else if(_loc3_.velocity.x >= 0 && _loc2_ > 0)
               {
                  _loc3_.velocity.x = _loc5_.minRunVelocity;
               }
            }
            _loc3_.acceleration.x = _loc2_ * _loc5_.baseAcceleration;
         }
         else
         {
            _loc3_.maxVelocity.x = _loc5_.maxVelocityX * 0.5;
            _loc3_.zeroAcceleration("x");
         }
      }
      
      private function moveGroundFriction(param1:CharacterMovementNode) : void
      {
         var _loc2_:Point = null;
         if(param1.motion.acceleration.x == 0)
         {
            if(!param1.motionControl.moveToTarget)
            {
               _loc2_ = CharUtils.getFriction(param1.entity);
               if(_loc2_)
               {
                  param1.motion.friction.x = _loc2_.x;
               }
               else
               {
                  param1.motion.friction.x = param1.charMotionControl.frictionStop;
               }
            }
            else
            {
               param1.motion.friction.x = param1.charMotionControl.frictionAccel;
            }
         }
         else
         {
            param1.motion.friction.x = 0;
         }
      }
      
      private function moveAir(param1:CharacterMovementNode) : void
      {
         var _loc2_:Number = NaN;
         if(param1.motion.velocity.y > param1.charMotionControl.maxFallingVelocity)
         {
            param1.motion.velocity.y = param1.charMotionControl.maxFallingVelocity;
         }
         param1.motion.acceleration.y = param1.charMotionControl.gravity;
         param1.motion.acceleration.x = 0;
         param1.motion.friction.x = 0;
         param1.motion.maxVelocity.x = param1.charMotionControl.maxAirVelocityX;
         if(param1.motionControl.lockInput && !param1.motionControl.forceTarget)
         {
            return;
         }
         if(param1.charMotionControl.allowAutoTarget || param1.motionControl.inputActive)
         {
            _loc2_ = 0;
            if(param1.motionTarget.targetDeltaX > param1.charMotionControl.inputDeadzoneX)
            {
               _loc2_ = Math.min(param1.motionTarget.targetDeltaX,param1.charMotionControl.moveFactorX);
            }
            else if(param1.motionTarget.targetDeltaX < -param1.charMotionControl.inputDeadzoneX)
            {
               _loc2_ = Math.max(param1.motionTarget.targetDeltaX,-param1.charMotionControl.moveFactorX);
            }
            param1.motion.velocity.x = _loc2_ * param1.charMotionControl.airMultiplier;
         }
      }
      
      private function moveWater(param1:CharacterMovementNode) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc5_:Number = NaN;
         if(param1.motionControl.moveToTarget && !param1.motionControl.lockInput)
         {
            _loc3_ = param1.motionControl.forceTarget ? 0 : param1.charMotionControl.inputDeadzoneY;
            _loc4_ = 0;
            if(param1.motionTarget.targetDeltaY > _loc3_)
            {
               _loc4_ = Math.min(param1.motionTarget.targetDeltaY / param1.charMotionControl.moveFactorX,1);
            }
            else if(param1.motionTarget.targetDeltaY < -_loc3_)
            {
               _loc4_ = Math.max(param1.motionTarget.targetDeltaY / param1.charMotionControl.moveFactorX,-1);
            }
            param1.motion.velocity.y = _loc4_ * (param1.charMotionControl.diveSpeed * 0.9);
         }
         if(param1.charMotionControl.allowAutoTarget && !param1.motionControl.lockInput)
         {
            _loc2_ = 0;
            if(param1.motionTarget.targetDeltaX > param1.charMotionControl.inputDeadzoneX)
            {
               _loc2_ = Math.min(param1.motionTarget.targetDeltaX / param1.charMotionControl.moveFactorX,1);
            }
            else if(param1.motionTarget.targetDeltaX < -param1.charMotionControl.inputDeadzoneX)
            {
               _loc2_ = Math.min(param1.motionTarget.targetDeltaX / param1.charMotionControl.moveFactorX,-1);
            }
            if(!param1.motionControl.moveToTarget)
            {
               _loc2_ *= 0.3;
            }
            param1.motion.velocity.x = _loc2_ * param1.charMotionControl.diveSpeed;
         }
         if(Math.abs(_loc2_) > 0)
         {
            _loc5_ = GeomUtils.degreesBetween(param1.spatial.x,param1.spatial.y,param1.motionTarget.targetX,param1.motionTarget.targetY);
            if(param1.spatial.scaleX > 0)
            {
               if(_loc5_ < 30)
               {
                  _loc5_ = 30;
               }
               else if(_loc5_ > 75)
               {
                  _loc5_ = 75;
               }
               param1.spatial.rotation = _loc5_ - (90 - 30);
            }
            else
            {
               if(_loc5_ >= 90 && _loc5_ < 105)
               {
                  _loc5_ = 105;
               }
               else if(_loc5_ > 150 || _loc5_ < 0)
               {
                  _loc5_ = 150;
               }
               param1.spatial.rotation = _loc5_ - (90 + 30);
            }
         }
      }
      
      private function moveWaterTouch(param1:CharacterMovementNode) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc2_:Number = 0;
         if(param1.motionControl.moveToTarget)
         {
            _loc3_ = 0;
            if(param1.motionTarget.targetDeltaY > param1.charMotionControl.inputDeadzoneY)
            {
               _loc3_ = Math.min(param1.motionTarget.targetDeltaY / param1.charMotionControl.moveFactorX,1);
            }
            else if(param1.motionTarget.targetDeltaY < -param1.charMotionControl.inputDeadzoneY)
            {
               _loc3_ = Math.max(param1.motionTarget.targetDeltaY / param1.charMotionControl.moveFactorX,-1);
            }
            param1.motion.velocity.y = _loc3_ * (param1.charMotionControl.diveSpeed * 0.9);
            if(param1.motionTarget.targetDeltaX > param1.charMotionControl.inputDeadzoneX)
            {
               _loc2_ = Math.min(param1.motionTarget.targetDeltaX / param1.charMotionControl.moveFactorX,1);
            }
            else if(param1.motionTarget.targetDeltaX < -param1.charMotionControl.inputDeadzoneX)
            {
               _loc2_ = Math.min(param1.motionTarget.targetDeltaX / param1.charMotionControl.moveFactorX,-1);
            }
            param1.motion.velocity.x = _loc2_ * param1.charMotionControl.diveSpeed;
         }
         if(Math.abs(_loc2_) > 0)
         {
            _loc4_ = GeomUtils.degreesBetween(param1.spatial.x,param1.spatial.y,param1.motionTarget.targetX,param1.motionTarget.targetY);
            if(param1.spatial.scaleX > 0)
            {
               if(_loc4_ < 30)
               {
                  _loc4_ = 30;
               }
               else if(_loc4_ > 75)
               {
                  _loc4_ = 75;
               }
               param1.spatial.rotation = _loc4_ - (90 - 30);
            }
            else
            {
               if(_loc4_ >= 90 && _loc4_ < 105)
               {
                  _loc4_ = 105;
               }
               else if(_loc4_ > 150 || _loc4_ < 0)
               {
                  _loc4_ = 150;
               }
               param1.spatial.rotation = _loc4_ - (90 + 30);
            }
         }
      }
      
      private function moveClimb(param1:CharacterMovementNode) : void
      {
         var _loc5_:Number = NaN;
         var _loc3_:Motion = param1.motion;
         var _loc4_:MotionControl = param1.motionControl;
         var _loc6_:CharacterMotionControl = param1.charMotionControl;
         var _loc2_:Number = 0;
         if(_loc4_.moveToTarget)
         {
            if(param1.motionTarget.targetDeltaY > param1.edge.rectangle.bottom / 2)
            {
               _loc3_.velocity.y = _loc6_.climbDownVelocity;
            }
            else if(param1.motionTarget.targetDeltaY < -param1.charMotionControl.inputDeadzoneY)
            {
               _loc3_.velocity.y = _loc6_.climbUpVelocity;
            }
            else if(Math.abs(_loc3_.velocity.y) > 1)
            {
               _loc3_.velocity.y *= 0.95;
            }
            else
            {
               _loc3_.velocity.y = 0;
            }
            _loc5_ = param1.motionControl.forceTarget ? param1.charMotionControl.inputDeadzoneX : _loc6_.climbMinXDistance;
            if(param1.motionTarget.targetDeltaX > _loc5_)
            {
               _loc2_ = Math.min(param1.motionTarget.targetDeltaX / _loc6_.moveFactorX,1);
            }
            else if(param1.motionTarget.targetDeltaX < -_loc5_)
            {
               _loc2_ = Math.max(param1.motionTarget.targetDeltaX / _loc6_.moveFactorX,-1);
            }
         }
         else if(_loc3_.velocity.y != 0)
         {
            if(_loc3_.velocity.y > 5)
            {
               _loc3_.acceleration.y = -800;
            }
            else
            {
               _loc3_.zeroMotion("y");
            }
         }
         _loc3_.maxVelocity.x = param1.charMotionControl.maxVelocityX * Math.max(0.5,Math.abs(_loc2_));
         _loc3_.velocity.x *= _loc6_.climbDampen;
         _loc3_.acceleration.x = _loc2_ * param1.charMotionControl.baseAcceleration;
      }
   }
}

