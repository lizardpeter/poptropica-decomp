package game.data.specialAbility.islands.time
{
   import engine.components.Motion;
   import game.components.entity.character.CharacterMotionControl;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   
   public class SlowFall extends SpecialAbility
   {
      
      public var _gravityDampening:Number = -1000;
      
      private var _charMotion:CharacterMotionControl;
      
      public function SlowFall()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         _charMotion = CharacterMotionControl(node.entity.get(CharacterMotionControl));
         super.data.isActive = true;
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         var charState:String = null;
         var motion:Motion = null;
         if(super.data.isActive)
         {
            charState = CharUtils.getStateType(super.entity);
            motion = Motion(super.entity.get(Motion));
            if(charState == "jump" || charState == "fall")
            {
               _charMotion.spinEnd = true;
               if(motion.velocity.y > 0)
               {
                  _charMotion.gravity = MotionUtils.GRAVITY + _gravityDampening;
               }
               else
               {
                  _charMotion.gravity = MotionUtils.GRAVITY;
               }
            }
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         super.data.isActive = false;
         if(_charMotion)
         {
            _charMotion.gravity = MotionUtils.GRAVITY;
         }
      }
   }
}

