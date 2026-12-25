package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.EntityUtils;
   
   public class SetVisibleAction extends ActionCommand
   {
      
      public var object:*;
      
      public var visibility:Boolean;
      
      public function SetVisibleAction(param1:*, param2:Boolean)
      {
         super();
         this.object = param1;
         this.visibility = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         if(object)
         {
            if(object is Entity)
            {
               EntityUtils.visible(object,visibility,true);
            }
            else
            {
               object.visible = visibility;
            }
         }
         param1();
      }
   }
}

