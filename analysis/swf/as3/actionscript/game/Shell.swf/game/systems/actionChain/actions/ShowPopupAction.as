package game.systems.actionChain.actions
{
   import engine.group.Group;
   import engine.util.Command;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.ui.popup.Popup;
   import game.util.SceneUtil;
   
   public class ShowPopupAction extends ActionCommand
   {
      
      private var popup:Popup;
      
      private var overrideInputLock:Boolean;
      
      public function ShowPopupAction(param1:Popup, param2:Boolean = true)
      {
         this.popup = param1;
         this.overrideInputLock = param2;
         super();
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         param2.addChildGroup(popup);
         popup.popupRemoved.addOnce(param1);
         if(overrideInputLock)
         {
            SceneUtil.lockInput(param2,false);
            popup.popupRemoved.addOnce(Command.create(SceneUtil.lockInput,param2,true));
         }
      }
   }
}

