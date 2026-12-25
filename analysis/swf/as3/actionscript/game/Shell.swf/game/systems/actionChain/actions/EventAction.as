package game.systems.actionChain.actions
{
   import engine.ShellApi;
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class EventAction extends ActionCommand
   {
      
      private var api:ShellApi;
      
      private var triggerEvent:String;
      
      private var waitEvent:String;
      
      public var saveEvent:Boolean = false;
      
      private var _callback:Function;
      
      public function EventAction(param1:ShellApi, param2:String = null, param3:String = null, param4:Boolean = false)
      {
         super();
         this.api = param1;
         this.triggerEvent = param2;
         this.waitEvent = param3;
         this.saveEvent = param4;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         if(this.triggerEvent != null)
         {
            this.api.triggerEvent(triggerEvent,saveEvent);
         }
         if(waitEvent != null)
         {
            this._callback = param1;
            api.eventTriggered.add(this.eventComplete);
         }
         else
         {
            param1();
         }
      }
      
      private function eventComplete(param1:String, param2:Boolean, param3:Boolean = false, param4:String = null) : void
      {
         if(param1 == waitEvent)
         {
            api.eventTriggered.remove(this.eventComplete);
            _callback();
         }
      }
   }
}

