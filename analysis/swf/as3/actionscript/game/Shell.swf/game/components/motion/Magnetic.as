package game.components.motion
{
   import ash.core.Component;
   
   public class Magnetic extends Component
   {
      
      public var polarity:uint;
      
      public function Magnetic(param1:uint = 0)
      {
         super();
         this.polarity = param1;
      }
   }
}

