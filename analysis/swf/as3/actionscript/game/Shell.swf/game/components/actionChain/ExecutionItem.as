package game.components.actionChain
{
   import game.systems.actionChain.ActionCommand;
   
   public class ExecutionItem
   {
      
      public static const PREACTION:int = 1;
      
      public static const ACTING:int = 2;
      
      public static const COMPLETE:int = 3;
      
      public static const POSTACTION:int = 4;
      
      public var action:ActionCommand;
      
      public var timer:Number;
      
      public var callback:Function;
      
      public var state:int;
      
      public var batchId:int;
      
      internal var prev:ExecutionItem;
      
      internal var next:ExecutionItem;
      
      public function ExecutionItem(param1:ActionCommand, param2:Function, param3:int)
      {
         super();
         this.action = param1;
         this.callback = param2;
         this.batchId = param3;
      }
      
      public function actionDone(... rest) : void
      {
         state = 3;
      }
   }
}

