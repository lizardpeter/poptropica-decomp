package game.scenes.virusHunter.heart.components
{
   import ash.core.Component;
   
   public class RigidArmMode extends Component
   {
      
      public static const INACTIVE:uint = 0;
      
      public static const TARGET:uint = 1;
      
      public static const EXTEND:uint = 2;
      
      public static const RETRACT:uint = 4;
      
      public static const SWAY:uint = 8;
      
      public static const RESTORE:uint = 16;
      
      public var curMode:uint;
      
      public function RigidArmMode(mode:uint = 0)
      {
         super();
         curMode = mode;
      }
      
      public function addMode(mode:uint) : void
      {
         curMode |= mode;
      }
      
      public function removeMode(mode:uint) : void
      {
         curMode &= ~mode;
      }
   }
}

