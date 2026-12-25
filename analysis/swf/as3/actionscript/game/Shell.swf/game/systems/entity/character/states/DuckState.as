package game.systems.entity.character.states
{
   import engine.components.Motion;
   import game.components.Viewport;
   import game.components.entity.character.CharacterMotionControl;
   import game.data.animation.entity.character.DuckDown;
   import game.data.animation.entity.character.DuckSpin;
   import game.data.animation.entity.character.DuckSpinUp;
   import game.data.animation.entity.character.DuckUp;
   import game.util.CharUtils;
   import game.util.ClassUtils;
   import game.util.Utils;
   
   public class DuckState extends CharacterState
   {
      
      private var _minXDistanceSpin:Number;
      
      private var _maxXDistanceSpin:Number;
      
      public function DuckState()
      {
         super();
         super.type = "duck";
      }
      
      override public function setViewport(param1:Viewport) : void
      {
         _minXDistanceSpin = param1.width * 0.05;
         _maxXDistanceSpin = param1.width * 0.1;
      }
      
      override public function check() : Boolean
      {
         if(!node.motionControl.forceTarget)
         {
            if(node.motionControl.moveToTarget)
            {
               if(node.motionTarget.targetDeltaY > node.edge.rectangle.bottom + node.charMotionControl.duckBufferY)
               {
                  if(Math.abs(node.motionTarget.targetDeltaX) < node.charMotionControl.duckDeltaX)
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
      
      override public function start() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Motion = null;
         var _loc3_:Number = NaN;
         var _loc4_:CharacterMotionControl = node.charMotionControl;
         _loc4_.ignoreVelocityDirection = false;
         node.charMovement.state = "none";
         if(_loc4_.spinning)
         {
            super.setAnim(DuckSpin);
            _loc4_.spinSpeed = _loc4_.spinLandRotation * Utils.getCharge(_loc4_.spinSpeed);
            _loc4_.spinEnd = true;
            super.updateStage = updateSpin;
         }
         else
         {
            _loc1_ = Math.min(Math.abs(node.motionTarget.targetDeltaX),_maxXDistanceSpin);
            if(_loc1_ > _minXDistanceSpin)
            {
               super.setAnim(DuckSpin);
               _loc4_.spinning = true;
               _loc4_.spinCount = 1;
               _loc4_.spinSpeed = _loc4_.duckRotation;
               super.updateStage = updateSpin;
               _loc2_ = node.motion;
               if(Math.abs(_loc2_.velocity.x) < _loc4_.walkSpeed)
               {
                  super.resetMotion();
                  _loc2_.friction.x = _loc4_.duckFriction;
                  _loc3_ = _loc1_ / _minXDistanceSpin;
                  _loc2_.velocity.x = _loc4_.duckSpeed * _loc3_ * Utils.getCharge(node.motionTarget.targetDeltaX);
               }
            }
            else
            {
               super.setAnim(DuckDown);
               super.updateStage = updateDown;
            }
         }
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:CharacterMotionControl = node.charMotionControl;
         if(node.hazardCollider.isHit)
         {
            node.fsmControl.setState("hurt");
            return;
         }
         if(!node.platformCollider.isHit)
         {
            node.fsmControl.setState("fall");
            return;
         }
         super.updateStage();
      }
      
      private function updateDown() : void
      {
         if(CharUtils.animAtLastFrame(node.entity,DuckDown))
         {
            node.motion.velocity.x = 0;
            node.motion.acceleration.x = 0;
            node.motion.friction.x = 0;
            super.updateStage = updateWait;
            super.updateStage();
         }
      }
      
      private function updateSpin() : void
      {
         if(node.charMotionControl.spinStopped)
         {
            if(node.motionControl.moveToTarget && check())
            {
               node.motion.velocity.x = 0;
               node.motion.acceleration.x = 0;
               node.motion.friction.x = 0;
               super.updateStage = updateWait;
               return;
            }
            beginUp();
            super.updateStage = updateUp;
            return;
         }
      }
      
      private function beginUp() : void
      {
         var _loc1_:Class = ClassUtils.getClassByObject(node.primary.current);
         if(_loc1_ == DuckDown)
         {
            super.setAnim(DuckUp,true);
         }
         else if(_loc1_ == DuckSpin)
         {
            super.setAnim(DuckSpinUp,true);
         }
         else
         {
            trace("Error :: DuckState :: beginUp :: Not coming from a valid animation.");
         }
      }
      
      private function updateWait() : void
      {
         node.motion.velocity.x = 0;
         node.motion.acceleration.x = 0;
         node.motion.friction.x = 0;
         if(!check())
         {
            beginUp();
            super.updateStage = updateUp;
         }
      }
      
      private function updateUp() : void
      {
         if(node.charMotionControl.animEnded)
         {
            node.charMotionControl.animEnded = false;
            if(node.fsmControl.check("run"))
            {
               node.fsmControl.setState("run");
               return;
            }
            if(node.fsmControl.check("walk"))
            {
               node.fsmControl.setState("walk");
               return;
            }
            node.motion.velocity.x = 0;
            node.motion.acceleration.x = 0;
            node.fsmControl.setState("stand");
            return;
         }
      }
   }
}

