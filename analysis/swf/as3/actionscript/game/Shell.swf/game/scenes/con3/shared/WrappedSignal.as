package game.scenes.con3.shared
{
   import ash.core.Component;
   import org.osflash.signals.Signal;
   
   public class WrappedSignal extends Component
   {
      
      public var signal:Signal;
      
      public function WrappedSignal()
      {
         super();
         signal = new Signal();
      }
      
      override public function destroy() : void
      {
         if(signal)
         {
            signal.removeAll();
            signal = null;
         }
         super.destroy();
      }
   }
}

