package game.components.motion
{
   import ash.core.Component;
   
   public class Mass extends Component
   {
      
      public var mass:Number;
      
      public function Mass(param1:Number = 100)
      {
         super();
         this.mass = param1;
      }
   }
}

