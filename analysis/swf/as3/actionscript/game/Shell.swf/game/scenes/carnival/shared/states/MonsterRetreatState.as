package game.scenes.carnival.shared.states
{
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.motion.MotionTarget;
   import game.data.animation.entity.character.Run;
   import game.systems.entity.character.states.CharacterState;
   
   public class MonsterRetreatState extends CharacterState
   {
      
      public var maskOn:Boolean = false;
      
      public var originalLocation:Point;
      
      public function MonsterRetreatState()
      {
         super();
         super.type = "retreat";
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
         var targetSpatial:Spatial = node.entity.get(MotionTarget).targetSpatial;
         target.useSpatial = false;
         if(Math.abs(target.targetX - node.spatial.x) < 10)
         {
            node.fsmControl.setState("stand");
            return;
         }
         if(Math.abs(targetSpatial.x - node.spatial.x) < 200 && Math.abs(targetSpatial.x - originalLocation.x) < 500 && targetSpatial.y >= 1440 && !maskOn)
         {
            node.fsmControl.setState("attack");
            return;
         }
      }
   }
}

