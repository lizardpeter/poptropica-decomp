package game.systems.entity.character.states.movieClip
{
   import game.components.entity.character.CharacterMotionControl;
   
   public class MCFallState extends MCState
   {
      
      public var fallLabel:String = "fall";
      
      public function MCFallState()
      {
         super();
         super.type = "fall";
      }
      
      override public function check() : Boolean
      {
         return !node.platformCollider.isHit;
      }
      
      override public function start() : void
      {
         if(!node.charMotionControl.spinning)
         {
            this.setLabel(fallLabel);
         }
         node.charMotionControl.ignoreVelocityDirection = true;
         node.charMovement.state = "air";
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:CharacterMotionControl = node.charMotionControl;
         if(node.fsmControl.check("hurt"))
         {
            node.motionControl.moveToTarget = false;
            node.fsmControl.setState("hurt");
            return;
         }
         if(node.fsmControl.check("climb"))
         {
            node.motionControl.moveToTarget = false;
            node.fsmControl.setState("climb");
            return;
         }
         if(node.platformCollider.isHit)
         {
            if(Math.abs(node.motion.velocity.x) > node.charMotionControl.runSpeed)
            {
               super.directionByVelocity();
            }
            node.fsmControl.setState("land");
            return;
         }
         if(node.fsmControl.check("swim"))
         {
            node.motionControl.moveToTarget = false;
            node.fsmControl.setState("land");
            return;
         }
      }
   }
}

