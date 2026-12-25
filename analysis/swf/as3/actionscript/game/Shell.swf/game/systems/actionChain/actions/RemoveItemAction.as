package game.systems.actionChain.actions
{
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.ItemGroup;
   import game.systems.actionChain.ActionCommand;
   
   public class RemoveItemAction extends ActionCommand
   {
      
      public var itemName:String;
      
      public var showPopup:Boolean;
      
      public var removeEvent:Boolean;
      
      public var item_taker:String;
      
      public function RemoveItemAction(param1:String, param2:String, param3:Boolean = true, param4:Boolean = true)
      {
         super();
         this.itemName = param1;
         this.showPopup = param3;
         this.removeEvent = param4;
         this.item_taker = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc4_:ItemGroup = null;
         if(removeEvent)
         {
            param2.shellApi.removeItem(this.itemName);
         }
         if(this.showPopup)
         {
            _loc4_ = param2.getGroupById("itemGroup") as ItemGroup;
            _loc4_.takeItem(this.itemName,this.item_taker);
         }
         param1();
      }
   }
}

