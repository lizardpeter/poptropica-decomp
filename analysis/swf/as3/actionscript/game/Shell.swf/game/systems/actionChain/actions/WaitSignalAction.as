package game.systems.actionChain.actions
{
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class WaitSignalAction extends ActionCommand
   {
      
      private var waitSignal:Object;
      
      private var _callback:Function;
      
      public function WaitSignalAction(param1:Object)
      {
         super();
         this.waitSignal = param1;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         this._callback = param1;
         if(this.waitSignal != null)
         {
            this.waitSignal.addOnce(this.endAction);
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

