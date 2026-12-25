package game.systems.actionChain.actions
{
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class WaitCallbackAction extends ActionCommand
   {
      
      private var startFunction:Function;
      
      private var _callback:Function;
      
      public function WaitCallbackAction(param1:Function)
      {
         super();
         this.startFunction = param1;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         this._callback = param1;
         if(startFunction != null)
         {
            startFunction(endAction);
         }
      }
      
      public function endAction(... rest) : void
      {
         var _loc2_:Function = this._callback;
         if(_loc2_ == null)
         {
            return;
         }
         this._callback = null;
         _loc2_();
      }
   }
}

