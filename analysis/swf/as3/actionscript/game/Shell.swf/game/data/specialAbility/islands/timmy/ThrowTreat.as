package game.data.specialAbility.islands.timmy
{
   import game.components.entity.Dialog;
   import game.data.specialAbility.character.ThrowItem;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scenes.timmy.TimmyEvents;
   
   public class ThrowTreat extends ThrowItem
   {
      
      private var _events:TimmyEvents;
      
      private const SAVE_TREATS:String = "save_treats";
      
      private const SCHOOL:String = "School";
      
      private const TOTAL:String = "total";
      
      public function ThrowTreat()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var dialog:Dialog = null;
         if(super.group.getEntityById("total"))
         {
            if(this.shellApi.checkEvent("total_following"))
            {
               if(this.shellApi.sceneName == "School" && shellApi.checkEvent("got_detective_log_page_5") && shellApi.checkEvent("total_following") && !shellApi.checkEvent("freed_rollo"))
               {
                  this.shellApi.triggerEvent("use_treats_school");
               }
               else
               {
                  super.activate(node);
               }
            }
            else if(!this.shellApi.checkEvent("total_present"))
            {
               this.shellApi.triggerEvent("call_total");
            }
            else
            {
               super.activate(node);
            }
         }
         else if(this.shellApi.sceneName == "TimmysHouse" && this.shellApi.checkEvent("total_in_house"))
         {
            this.shellApi.triggerEvent("call_total");
         }
         else
         {
            dialog = node.entity.get(Dialog);
            dialog.sayById("save_treats");
         }
      }
   }
}

