package game.systems.actionChain
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.components.actionChain.ActionExecutor;
   import game.nodes.specialAbility.SpecialAbilityNode;
   
   public class ActionCommand
   {
      
      public static var DefaultExecutor:ActionExecutor;
      
      public var name:String;
      
      public var entity:Entity;
      
      public var lockInput:Boolean = false;
      
      public var startDelay:Number = 0;
      
      public var endDelay:Number = 0;
      
      public var noWait:Boolean = false;
      
      public var update:Function;
      
      public function ActionCommand()
      {
         super();
      }
      
      public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
      }
      
      public function run(param1:Group, param2:Function) : void
      {
         var _loc3_:ActionExecutionSystem = param1.getSystem(ActionExecutionSystem) as ActionExecutionSystem;
         if(_loc3_ == null)
         {
            _loc3_ = param1.addSystem(new ActionExecutionSystem()) as ActionExecutionSystem;
         }
         _loc3_.getDefaultExecutor().addAction(this,param2);
      }
      
      public function execute(param1:Function, param2:ActionExecutor = null) : void
      {
         if(param2)
         {
            param2.addAction(this,param1);
         }
         else
         {
            DefaultExecutor.addAction(this,param1);
         }
      }
      
      public function cancel() : void
      {
      }
      
      public function revert(param1:Group) : void
      {
      }
   }
}

