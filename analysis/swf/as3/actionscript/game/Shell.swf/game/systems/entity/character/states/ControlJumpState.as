package game.systems.entity.character.states
{
   import game.data.animation.entity.character.Jump;
   import game.nodes.entity.character.CharacterStateNode;
   import game.util.CharUtils;
   
   public class ControlJumpState extends JumpState
   {
      
      public var faceRight:Boolean;
      
      public function ControlJumpState(param1:Boolean = true)
      {
         super();
         super.type = "controlJump";
         faceRight = param1;
      }
      
      override public function start() : void
      {
         node.charMotionControl.ignoreVelocityDirection = true;
         CharUtils.setDirection(node.entity,faceRight);
         super.updateStage = this.updateCheckTrigger;
         node.charMotionControl.jumpDampener = 1;
         node.charMovement.state = "none";
         setAnim(Jump);
      }
      
      override protected function applyJumpVelocity(param1:CharacterStateNode, param2:Number = 1) : void
      {
         var _loc4_:Number = param1.motionTarget.targetDeltaX / _jumpFactorX;
         var _loc3_:Number = param1.motionTarget.targetDeltaY / _jumpFactorY;
         if(Math.abs(_loc4_) > Math.abs(_loc3_))
         {
            _loc3_ = -Math.abs(_loc4_);
         }
         if(_loc4_ > 0.365)
         {
            _loc4_ = 0.365;
         }
         else if(_loc4_ < -0.365)
         {
            _loc4_ = -0.365;
         }
         if(_loc3_ < -1)
         {
            _loc3_ = -1;
         }
         else if(_loc3_ > -0.33)
         {
            _loc3_ = -0.33;
         }
         param1.motion.velocity.x = param1.charMotionControl.jumpVelocity * -_loc4_ * param2;
         param1.motion.velocity.y = param1.charMotionControl.jumpVelocity * -_loc3_ * param2;
      }
      
      override protected function updateCheckLand() : void
      {
         CharUtils.setDirection(node.entity,faceRight);
         if(node.platformCollider.isHit)
         {
            node.motion.zeroMotion();
            node.fsmControl.setState("land");
            return;
         }
         if(node.fsmControl.check("swim"))
         {
            node.fsmControl.setState("land");
            return;
         }
         move();
      }
   }
}

