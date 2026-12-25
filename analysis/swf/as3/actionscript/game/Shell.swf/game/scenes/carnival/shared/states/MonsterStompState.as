package game.scenes.carnival.shared.states
{
   import engine.components.Spatial;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.motion.MotionTarget;
   import game.data.animation.entity.character.Stomp;
   import game.systems.entity.character.states.CharacterState;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   
   public class MonsterStompState extends CharacterState
   {
      
      public var maskOn:Boolean = false;
      
      public function MonsterStompState()
      {
         super();
         super.type = "stomp";
      }
      
      override public function start() : void
      {
         super.setAnim(Stomp);
         node.charMotionControl.ignoreVelocityDirection = false;
         SkinUtils.setSkinPart(node.entity,"mouth","angry");
         node.charMovement.state = "ground";
      }
      
      override public function update(time:Number) : void
      {
         var charControl:CharacterMotionControl = node.charMotionControl;
         var targetSpatial:Spatial = node.entity.get(MotionTarget).targetSpatial;
         if(Math.abs(targetSpatial.x - node.spatial.x) > 280 || targetSpatial.y < 1440 || maskOn)
         {
            node.fsmControl.setState("stand");
            return;
         }
         if(Math.abs(targetSpatial.x - node.spatial.x) < 200 && targetSpatial.y >= 1440)
         {
            node.fsmControl.setState("attack");
            return;
         }
         if(CharUtils.animAtLastFrame(node.entity,Stomp))
         {
            node.timeline.reset();
         }
      }
   }
}

