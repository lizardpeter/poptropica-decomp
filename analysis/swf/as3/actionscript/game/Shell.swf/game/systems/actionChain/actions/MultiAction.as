package game.systems.actionChain.actions
{
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class MultiAction extends ActionCommand
   {
      
      private var actions:Vector.<ActionCommand>;
      
      private var _callback:Function;
      
      private var _completeCount:int;
      
      private var _executing:Boolean = false;
      
      public function MultiAction(param1:Vector.<ActionCommand> = null)
      {
         super();
         if(param1 == null)
         {
            actions = new Vector.<ActionCommand>();
         }
         else
         {
            actions = param1;
         }
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         if(actions.length == 0)
         {
            param1();
            return;
         }
         this._callback = param1;
         _completeCount = 0;
         _executing = true;
         DefaultExecutor.addActions(actions,actionComplete);
      }
      
      public function addAction(param1:ActionCommand) : void
      {
         if(_executing)
         {
            return;
         }
         actions.push(param1);
      }
      
      public function removeAction(param1:ActionCommand) : void
      {
         var _loc2_:int = 0;
         if(_executing)
         {
            return;
         }
         _loc2_ = actions.length - 1;
         while(_loc2_ >= 0)
         {
            if(actions[_loc2_] == param1)
            {
               actions[_loc2_] = actions[actions.length - 1];
               actions.pop();
            }
            _loc2_--;
         }
      }
      
      private function actionComplete(param1:ActionCommand) : void
      {
         if(++_completeCount == actions.length)
         {
            _executing = false;
            _callback();
         }
      }
   }
}

