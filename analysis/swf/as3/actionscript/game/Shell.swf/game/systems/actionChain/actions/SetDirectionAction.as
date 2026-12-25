package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.CharUtils;
   
   public class SetDirectionAction extends ActionCommand
   {
      
      private var faceRight:Boolean;
      
      public function SetDirectionAction(param1:Entity, param2:Boolean = true)
      {
         super();
         this.entity = param1;
         this.faceRight = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         CharUtils.setDirection(this.entity,faceRight);
         if(Boolean(param1))
         {
            param1();
         }
      }
   }
}

