package game.systems.actionChain.actions
{
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class GetItemAction extends ActionCommand
   {
      
      private var itemName:String;
      
      private var showPopup:Boolean;
      
      public function GetItemAction(param1:String, param2:Boolean = true)
      {
         super();
         this.itemName = param1;
         this.showPopup = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         param2.shellApi.getItem(this.itemName,null,this.showPopup);
         param1();
      }
   }
}

