package game.components.hit
{
   import ash.core.Component;
   import org.osflash.signals.Signal;
   
   public class GravityWell extends Component
   {
      
      public var radius:Number;
      
      public var mass:Number;
      
      public var reversed:Boolean;
      
      public var hitRange:Number;
      
      public var hitSignal:Signal = new Signal();
      
      public function GravityWell(param1:Number, param2:Number, param3:Number = 0, param4:Boolean = false)
      {
         super();
         this.hitRange = param3;
         radius = param1;
         this.mass = param2;
         reversed = param4;
      }
   }
}

