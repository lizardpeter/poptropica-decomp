package game.systems.entity.character.states.movieClip
{
   import game.systems.entity.character.states.IdleState;
   
   public class MCStandState extends MCState
   {
      
      protected var _idleCounter:int;
      
      public var standLabel:String = "stand";
      
      public function MCStandState()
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
         this.setLabel(this.standLabel);
         node.charMotionControl.ignoreVelocityDirection = false;
         node.charMovement.state = "ground";
      }
      
      override public function update(param1:Number) : void
      {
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

