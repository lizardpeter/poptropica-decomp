package game.systems.entity.character.states
{
   import game.components.entity.character.CharacterMotionControl;
   import game.data.animation.entity.character.Stand;
   
   public class StandState extends CharacterState
   {
      
      protected var _idleCounter:int;
      
      public var standAnim:Class = Stand;
      
      public function StandState()
      {
         super();
         super.type = "stand";
      }
      
      override public function start() : void
      {
         var _loc1_:IdleState = node.fsmControl.getState("idle") as IdleState;
         if(_loc1_)
         {
            _idleCounter = _loc1_.getDelay();
         }
         super.setAnim(standAnim);
         node.charMotionControl.ignoreVelocityDirection = false;
         node.charMovement.state = "ground";
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:CharacterMotionControl = node.charMotionControl;
         if(node.fsmControl.check("hurt"))
         {
            node.fsmControl.setState("hurt");
            return;
         }
         if(node.fsmControl.check("fall"))
         {
            node.fsmControl.setState("fall");
            return;
         }
         if(node.motionControl.moveToTarget)
         {
            if(node.fsmControl.check("jump"))
            {
               node.motion.zeroMotion("x");
               node.fsmControl.setState("jump");
               return;
            }
            if(node.fsmControl.check("duck"))
            {
               node.fsmControl.setState("duck");
               return;
            }
            if(node.fsmControl.check("push"))
            {
               node.fsmControl.setState("push");
               return;
            }
            if(node.fsmControl.check("walk"))
            {
               node.fsmControl.setState("walk");
               return;
            }
         }
         else if(node.fsmControl.hasType("idle"))
         {
            _idleCounter = _idleCounter - 1;
            if(_idleCounter <= 0)
            {
               node.fsmControl.setState("idle");
            }
         }
      }
   }
}

