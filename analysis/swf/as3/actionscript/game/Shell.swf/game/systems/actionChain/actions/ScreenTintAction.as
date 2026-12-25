package game.systems.actionChain.actions
{
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.ColorUtil;
   
   public class ScreenTintAction extends ActionCommand
   {
      
      private var color:uint;
      
      private var percent:Number;
      
      public function ScreenTintAction(param1:uint, param2:Number)
      {
         super();
         this.color = param1;
         this.percent = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         ColorUtil.tint(param2.shellApi.screenManager.container,color,percent);
         param1();
      }
      
      override public function revert(param1:Group) : void
      {
         ColorUtil.tint(param1.shellApi.screenManager.container,16777215,0);
      }
   }
}

