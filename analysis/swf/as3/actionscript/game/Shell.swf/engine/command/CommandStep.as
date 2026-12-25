package engine.command
{
   import org.osflash.signals.Signal;
   
   public class CommandStep
   {
      
      public var completed:Signal;
      
      public var completedAll:Signal;
      
      public function CommandStep()
      {
         super();
         this.completed = new Signal();
         this.completedAll = new Signal();
      }
      
      public function execute() : void
      {
      }
      
      public function complete(param1:int = 1) : void
      {
         this.completed.dispatch(param1);
      }
      
      public function completeAll() : void
      {
         this.completedAll.dispatch();
      }
   }
}

