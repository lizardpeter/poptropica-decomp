package game.systems.entity.character.states
{
   import game.components.animation.FSMControl;
   import game.components.entity.character.CharacterMotionControl;
   import game.data.animation.entity.character.Run;
   import game.util.SkinUtils;
   
   public class RunState extends CharacterState
   {
      
      public var runAnim:Class = Run;
      
      public function RunState()
      {
         super();
         super.type = "run";
      }
      
      override public function check() : Boolean
      {
         return Math.abs(node.motion.velocity.x) >= node.charMotionControl.runSpeed;
      }
      
      override public function start() : void
      {
         super.setAnim(runAnim);
         node.charMotionControl.ignoreVelocityDirection = false;
         node.charMotionControl.directionByVelocity = true;
         node.charMovement.state = "ground";
         SkinUtils.setEyeStates(node.entity,"squint","front",false);
      }
      
      override public function update(param1:Number) : void
      {
         var _loc3_:CharacterMotionControl = node.charMotionControl;
         var _loc4_:FSMControl = node.fsmControl;
         if(_loc4_.check("hurt"))
         {
            _loc4_.setState("hurt");
            return;
         }
         if(_loc4_.check("fall"))
         {
            _loc4_.setState("fall");
            return;
         }
         if(_loc4_.check("jump") && (node.motionControl.moveToTarget || !node.motionControl.inputActive))
         {
            _loc4_.setState("jump");
            return;
         }
         var _loc2_:Number = Math.abs(node.motion.velocity.x);
         if(node.motionControl.moveToTarget)
         {
            if(_loc4_.check("duck"))
            {
               _loc4_.setState("duck");
               return;
            }
            if(_loc4_.check("push"))
            {
               _loc4_.setState("push");
               return;
            }
         }
         else if(_loc4_.hasType("skid"))
         {
            if(_loc2_ >= node.charMotionControl.skidSpeed)
            {
               _loc4_.setState("skid");
               return;
            }
         }
         if(_loc2_ < _loc3_.runSpeed)
         {
            _loc4_.setState("walk");
            return;
         }
         if(_loc2_ < _loc3_.walkSpeed)
         {
            _loc4_.setState("stand");
            return;
         }
      }
   }
}

