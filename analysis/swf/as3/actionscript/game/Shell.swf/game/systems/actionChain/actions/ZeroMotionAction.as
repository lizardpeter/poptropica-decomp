package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.MotionUtils;
   
   public class ZeroMotionAction extends ActionCommand
   {
      
      public function ZeroMotionAction(param1:Entity)
      {
         super();
         this.entity = param1;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         MotionUtils.zeroMotion(entity);
         param1();
      }
   }
}

