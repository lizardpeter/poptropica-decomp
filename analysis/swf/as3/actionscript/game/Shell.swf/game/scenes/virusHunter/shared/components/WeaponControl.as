package game.scenes.virusHunter.shared.components
{
   import ash.core.Component;
   
   public class WeaponControl extends Component
   {
      
      public var weaponTriggered:Boolean = false;
      
      public var fire:Boolean;
      
      public var lockWhenInputInactive:Boolean = false;
      
      public var locked:Boolean = false;
      
      public function WeaponControl()
      {
         super();
      }
   }
}

