package game.systems.actionChain
{
   import engine.group.Group;
   import game.components.actionChain.ActionExecutor;
   import game.nodes.specialAbility.SpecialAbilityNode;
   
   public class ActionList extends ActionCommand
   {
      
      private var callback:Function;
      
      private var actions:Vector.<ActionCommand>;
      
      private var curIndex:int;
      
      private var executing:Boolean = false;
      
      private var executor:ActionExecutor;
      
      public function ActionList(param1:Vector.<ActionCommand> = null)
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
         this.callback = param1;
         curIndex = 0;
         executing = true;
         var _loc4_:ActionExecutionSystem = param2.getSystem(ActionExecutionSystem) as ActionExecutionSystem;
         if(_loc4_ == null)
         {
            _loc4_ = param2.addSystem(new ActionExecutionSystem()) as ActionExecutionSystem;
         }
         executor = _loc4_.getDefaultExecutor();
         executor.addAction(actions[0],actionComplete);
      }
      
      public function addAction(param1:ActionCommand) : void
      {
         if(executing)
         {
            return;
         }
         actions.push(param1);
      }
      
      public function removeAction(param1:ActionCommand) : void
      {
         var _loc2_:int = 0;
         if(executing)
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
         if(++curIndex >= actions.length)
         {
            executing = false;
            callback();
         }
         else
         {
            executor.addAction(actions[curIndex],actionComplete);
         }
      }
   }
}

