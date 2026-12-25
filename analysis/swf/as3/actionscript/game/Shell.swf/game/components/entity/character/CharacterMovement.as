package game.components.entity.character
{
   import ash.core.Component;
   
   public class CharacterMovement extends Component
   {
      
      public static const NONE:String = "none";
      
      public static const AIR:String = "air";
      
      public static const GROUND:String = "ground";
      
      public static const GROUND_FRICTION:String = "ground_friction";
      
      public static const CLIMB:String = "climb";
      
      public static const DIVE:String = "dive";
      
      public static const GRAVITY:String = "gravity";
      
      private var _active:Boolean = false;
      
      private var _state:String = "none";
      
      public var adjustHeadWithVelocity:Boolean = true;
      
      public function CharacterMovement()
      {
         super();
      }
      
      public function get active() : Boolean
      {
         return _active;
      }
      
      public function set active(param1:Boolean) : void
      {
         _active = param1;
         if(!_active)
         {
            _state = "none";
         }
      }
      
      public function get state() : String
      {
         return _state;
      }
      
      public function set state(param1:String) : void
      {
         _state = param1;
         active = _state != "none";
      }
   }
}

