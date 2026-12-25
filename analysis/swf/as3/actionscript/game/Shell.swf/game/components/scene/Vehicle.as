package game.components.scene
{
   import ash.core.Component;
   
   public class Vehicle extends Component
   {
      
      public var locked:Boolean = false;
      
      public var engineSoundFadeOut:Boolean = false;
      
      public var onlyRotateOnAccelerate:Boolean;
      
      public function Vehicle()
      {
         super();
      }
   }
}

