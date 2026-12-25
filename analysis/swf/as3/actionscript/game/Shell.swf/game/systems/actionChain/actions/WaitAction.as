package game.systems.actionChain.actions
{
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class WaitAction extends ActionCommand
   {
      
      public function WaitAction(param1:Number)
      {
         super();
         this.startDelay = param1;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         param1();
      }
   }
}

