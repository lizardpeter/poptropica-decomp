package game.systems.actionChain.actions
{
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class TriggerEventAction extends ActionCommand
   {
      
      private var event:String;
      
      private var save:Boolean;
      
      private var makeCurrent:Boolean;
      
      private var island:String;
      
      public function TriggerEventAction(param1:String, param2:Boolean = false, param3:Boolean = true, param4:String = null)
      {
         this.event = param1;
         this.save = param2;
         this.makeCurrent = param3;
         this.island = param4;
         super();
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         if(param2.shellApi)
         {
            param2.shellApi.triggerEvent(this.event,this.save,this.makeCurrent,this.island);
         }
         param1();
      }
   }
}

