package game.scenes.carnival.shared.states
{
   import game.components.entity.character.CharacterMotionControl;
   import game.components.motion.MotionTarget;
   import game.data.animation.entity.character.Run;
   import game.systems.entity.character.states.CharacterState;
   
   public class MonsterHitRetreatState extends CharacterState
   {
      
      public function MonsterHitRetreatState()
      {
         super();
         super.type = "hit_retreat";
      }
      
      override public function start() : void
      {
         super.setAnim(Run);
         node.charMotionControl.ignoreVelocityDirection = false;
         node.charMovement.state = "ground";
      }
      
      override public function update(time:Number) : void
      {
         var charControl:CharacterMotionControl = node.charMotionControl;
         var target:MotionTarget = node.entity.get(MotionTarget);
         target.useSpatial = false;
         if(Math.abs(target.targetX - node.spatial.x) < 10)
         {
            node.fsmControl.setState("stand");
            return;
         }
      }
   }
}

