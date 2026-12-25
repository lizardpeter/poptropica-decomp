package game.scenes.arab3.shared
{
   import ash.core.Component;
   import org.osflash.signals.Signal;
   
   public class DivinationTarget extends Component
   {
      
      public var response:Signal;
      
      public function DivinationTarget()
      {
         super();
         response = new Signal();
      }
   }
}

