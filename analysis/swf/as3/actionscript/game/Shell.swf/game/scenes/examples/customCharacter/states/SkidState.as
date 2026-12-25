package game.scenes.examples.customCharacter.states
{
   import game.components.animation.FSMControl;
   import game.components.entity.character.CharacterMotionControl;
   import game.util.CharUtils;
   
   public class SkidState extends CustomCharacterState
   {
      
      protected var _previousDirection:int = 0;
      
      public function SkidState()
      {
         super();
         super.type = "skid";
      }
      
      override public function start() : void
      {
         node.characterMotionControl.ignoreVelocityDirection = false;
         _previousDirection = node.spatial.scaleX > 0 ? 0 : 1;
         node.characterMovement.state = "ground";
      }
      
      override public function update(time:Number) : void
      {
         var charControl:CharacterMotionControl = node.characterMotionControl;
         var fsmControl:FSMControl = node.fsmControl;
         var directionChanged:Boolean = checkDirection();
         if(fsmControl.check("hurt"))
         {
            fsmControl.setState("hurt");
            return;
         }
         if(fsmControl.check("fall"))
         {
            fsmControl.setState("fall");
            return;
         }
         if(fsmControl.check("jump"))
         {
            fsmControl.setState("jump");
            return;
         }
         if(directionChanged)
         {
            fsmControl.setState("walk");
            return;
         }
         if(CharUtils.getFriction(node.entity) != null)
         {
            if(node.motion.velocity.x == 0)
            {
               fsmControl.setState("stand");
            }
         }
         else
         {
            node.motion.velocity.x = 0;
            fsmControl.setState("stand");
         }
      }
      
      private function checkDirection() : Boolean
      {
         var currentDirection:int = node.spatial.scaleX > 0 ? 0 : 1;
         var directionChanged:Boolean = _previousDirection != currentDirection;
         _previousDirection = currentDirection;
         return directionChanged;
      }
   }
}

