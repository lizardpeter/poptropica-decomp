package game.scenes.carnival.shared.states
{
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.motion.MotionTarget;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Walk;
   import game.systems.entity.character.states.CharacterState;
   import game.util.SkinUtils;
   
   public class MonsterStandState extends CharacterState
   {
      
      public var maskOn:Boolean = false;
      
      public var waitCounter:Number = 0;
      
      public function MonsterStandState()
      {
         super();
         super.type = "stand";
      }
      
      override public function start() : void
      {
         super.setAnim(Walk);
         SkinUtils.setSkinPart(node.entity,"mouth","14");
         SkinUtils.setEyeStates(node.entity,"squint");
         node.charMotionControl.ignoreVelocityDirection = false;
         node.charMotionControl.directionByVelocity = true;
         node.charMovement.state = "ground";
      }
      
      override public function update(time:Number) : void
      {
         var charControl:CharacterMotionControl = node.charMotionControl;
         var targetSpatial:Spatial = node.entity.get(MotionTarget).targetSpatial;
         if(node.entity.get(Motion).velocity.x == 0)
         {
            super.setAnim(Stand);
         }
         if(waitCounter <= 0 && !maskOn)
         {
            if(Math.abs(targetSpatial.x - node.spatial.x) < 280 && targetSpatial.y >= 1440)
            {
               node.fsmControl.setState("stomp");
               return;
            }
         }
         else
         {
            waitCounter -= 0.1;
         }
      }
   }
}

