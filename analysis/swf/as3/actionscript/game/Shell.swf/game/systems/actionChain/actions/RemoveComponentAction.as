package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class RemoveComponentAction extends ActionCommand
   {
      
      public var component:Class;
      
      public function RemoveComponentAction(param1:Entity, param2:Class)
      {
         super();
         this.entity = param1;
         this.component = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         this.entity.remove(this.component);
      }
   }
}

