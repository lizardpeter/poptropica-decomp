package game.systems.actionChain.actions
{
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class RemoveEntityAction extends ActionCommand
   {
      
      private var entityToRemove:*;
      
      public function RemoveEntityAction(param1:*)
      {
         super();
         this.entityToRemove = param1;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         if(entityToRemove is String)
         {
            entityToRemove = param2.getEntityById(entityToRemove);
         }
         if(entityToRemove)
         {
            param2.removeEntity(entityToRemove);
         }
         param1();
      }
   }
}

