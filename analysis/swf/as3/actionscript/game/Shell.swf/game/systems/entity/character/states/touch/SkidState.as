package game.systems.entity.character.states.touch
{
   import game.components.animation.FSMControl;
   import game.components.entity.character.CharacterMotionControl;
   import game.data.animation.entity.character.Skid;
   import game.systems.entity.character.states.SkidState;
   import game.util.CharUtils;
   
   public class SkidState extends game.systems.entity.character.states.SkidState
   {
      
      public function SkidState()
      {
         super();
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:CharacterMotionControl = node.charMotionControl;
         var _loc3_:FSMControl = node.fsmControl;
         if(_loc3_.check("hurt"))
         {
            _loc3_.setState("hurt");
            return;
         }
         if(_loc3_.check("fall"))
         {
            _loc3_.setState("fall");
            return;
         }
         if(node.motionControl.moveToTarget)
         {
            if(_loc3_.check("jump"))
            {
               _loc3_.setState("jump");
               return;
            }
            _loc3_.setState("walk");
            return;
         }
         if(CharUtils.getFriction(node.entity) != null)
         {
            if(node.motion.velocity.x == 0)
            {
               _loc3_.setState("stand");
            }
         }
         else if(CharUtils.animAtLastFrame(node.entity,Skid))
         {
            node.motion.velocity.x = 0;
            _loc3_.setState("stand");
            return;
         }
      }
   }
}

