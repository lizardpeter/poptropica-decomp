package game.components.hit
{
   import ash.core.Component;
   
   public class WeaponControlInput extends Component
   {
      
      public var fireKey:uint;
      
      public function WeaponControlInput(param1:uint = 0)
      {
         super();
         this.fireKey = param1;
      }
   }
}

