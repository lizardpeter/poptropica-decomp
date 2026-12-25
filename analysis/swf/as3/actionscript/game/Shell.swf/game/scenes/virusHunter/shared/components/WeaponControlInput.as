package game.scenes.virusHunter.shared.components
{
   import ash.core.Component;
   
   public class WeaponControlInput extends Component
   {
      
      public var fireKey:uint;
      
      public var triggerWeaponSelection:Boolean;
      
      public function WeaponControlInput(fireKey:uint = 0)
      {
         super();
         this.fireKey = fireKey;
      }
   }
}

