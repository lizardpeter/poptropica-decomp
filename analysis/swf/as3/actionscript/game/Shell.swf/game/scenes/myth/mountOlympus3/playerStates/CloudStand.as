package game.scenes.myth.mountOlympus3.playerStates
{
   import game.components.animation.FSMControl;
   import game.components.entity.character.CharacterMotionControl;
   import game.data.animation.entity.character.Stand;
   
   public class CloudStand extends CloudCharacterState
   {
      
      public static const TYPE:String = "cloudStand";
      
      private var _clickCounter:Number = 0;
      
      private var _checkForClick:Boolean;
      
      private const FIRE_DELAY:Number = 0.2;
      
      public function CloudStand()
      {
         super();
         super.type = "cloudStand";
      }
      
      override public function start() : void
      {
         _clickCounter = 0;
         _checkForClick = true;
         super.setAnim(Stand);
         node.charMotionControl.ignoreVelocityDirection = true;
      }
      
      override public function update(time:Number) : void
      {
         var fsmControl:FSMControl = node.fsmControl;
         var charControl:CharacterMotionControl = node.charMotionControl;
         if(fsmControl.check("cloudHurt"))
         {
            fsmControl.setState("cloudHurt");
            return;
         }
         if(node.motionControl.moveToTarget)
         {
            if(_checkForClick)
            {
               node.flight.move = false;
               _clickCounter += time;
               if(_clickCounter < 0.2)
               {
                  return;
               }
               _checkForClick = false;
            }
         }
         else
         {
            if(_checkForClick && _clickCounter > 0 && _clickCounter < 0.2)
            {
               node.flight.move = false;
               node.motion.zeroMotion();
               fsmControl.setState("cloudAttack");
               return;
            }
            _checkForClick = true;
            _clickCounter = 0;
         }
         node.flight.move = true;
      }
   }
}

