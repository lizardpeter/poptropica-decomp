package game.systems.entity.character.states
{
   import game.components.animation.FSMControl;
   import game.data.animation.entity.character.Walk;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   
   public class WalkState extends CharacterState
   {
      
      public var walkAnim:Class = Walk;
      
      public function WalkState()
      {
         super();
         super.type = "walk";
      }
      
      override public function check() : Boolean
      {
         return Math.abs(node.motion.velocity.x) >= node.charMotionControl.walkSpeed;
      }
      
      override public function start() : void
      {
         super.setAnim(walkAnim);
         node.charMotionControl.ignoreVelocityDirection = false;
         node.charMotionControl.directionByVelocity = true;
         node.charMovement.state = "ground";
         SkinUtils.setSkinPart(node.entity,"eyeState","squint",false);
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:FSMControl = node.fsmControl;
         if(_loc2_.check("hurt"))
         {
            _loc2_.setState("hurt");
            return;
         }
         if(_loc2_.check("fall"))
         {
            _loc2_.setState("fall");
            return;
         }
         if(node.motionControl.moveToTarget || !node.motionControl.inputActive)
         {
            if(_loc2_.check("jump"))
            {
               _loc2_.setState("jump");
               return;
            }
            if(_loc2_.check("duck"))
            {
               _loc2_.setState("duck");
               return;
            }
            if(_loc2_.check("push"))
            {
               _loc2_.setState("push");
               return;
            }
            if(_loc2_.check("run"))
            {
               _loc2_.setState("run");
               return;
            }
         }
         else if(_loc2_.hasType("skid"))
         {
            if(CharUtils.getFriction(node.entity) != null)
            {
               _loc2_.setState("skid");
            }
         }
         if(Math.abs(node.motion.velocity.x) < node.charMotionControl.walkSpeed)
         {
            _loc2_.setState("stand");
            return;
         }
      }
   }
}

