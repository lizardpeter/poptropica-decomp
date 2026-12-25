package game.systems.actionChain.actions
{
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class CallFunctionAction extends ActionCommand
   {
      
      public var func:Function;
      
      public var args:Array = [];
      
      public function CallFunctionAction(param1:Function, ... rest)
      {
         super();
         this.func = param1;
         if(rest && rest.length != 0)
         {
            this.args = rest;
         }
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         this.func.apply(null,this.args);
         param1();
      }
   }
}

