package game.systems.actionChain.actions
{
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class RemoveEventAction extends ActionCommand
   {
      
      private var event:String;
      
      private var island:String;
      
      public function RemoveEventAction(param1:String, param2:String = null)
      {
         super();
         this.event = param1;
         this.island = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         if(param2.shellApi)
         {
            param2.shellApi.removeEvent(event,island);
         }
         param1();
      }
   }
}

