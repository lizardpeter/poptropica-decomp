package game.systems.entity.character.states.touch
{
   import game.systems.entity.character.states.DiveState;
   
   public class DiveState extends game.systems.entity.character.states.DiveState
   {
      
      private var _directionXFactor:Number = 0;
      
      protected const ROTATION_OFFSET:int = 30;
      
      public function DiveState()
      {
         super();
         super.type = "dive";
      }
      
      override public function start() : void
      {
         _directionXFactor = 0;
         super.start();
      }
   }
}

