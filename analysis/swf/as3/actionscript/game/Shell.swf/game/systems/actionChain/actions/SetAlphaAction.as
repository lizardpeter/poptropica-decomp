package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class SetAlphaAction extends ActionCommand
   {
      
      public var object:*;
      
      public var alpha:Number;
      
      public function SetAlphaAction(param1:*, param2:Number)
      {
         super();
         this.object = param1;
         this.alpha = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         if(object)
         {
            if(object is Entity)
            {
               Entity(object).get(Display).alpha = alpha;
            }
            else
            {
               object.alpha = alpha;
            }
         }
         param1();
      }
      
      override public function revert(param1:Group) : void
      {
         if(object)
         {
            if(object is Entity)
            {
               Entity(object).get(Display).alpha = 1;
            }
            else
            {
               object.alpha = 1;
            }
         }
      }
   }
}

