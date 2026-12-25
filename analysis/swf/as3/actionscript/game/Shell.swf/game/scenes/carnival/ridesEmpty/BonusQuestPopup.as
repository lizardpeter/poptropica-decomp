package game.scenes.carnival.ridesEmpty
{
   import flash.display.DisplayObjectContainer;
   import game.scenes.carnival.CarnivalEvents;
   import game.ui.elements.MultiStateButton;
   import game.ui.popup.BonusQuestBlockerPopup;
   
   public class BonusQuestPopup extends BonusQuestBlockerPopup
   {
      
      private var btnMembership:MultiStateButton;
      
      private var btnBeginQuest:MultiStateButton;
      
      private var gCampaignName:String = "MonsterCarnival";
      
      private var isMember:Boolean;
      
      private var carnivalEvents:CarnivalEvents;
      
      public function BonusQuestPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         var events:CarnivalEvents = new CarnivalEvents();
         super.configBonusQuestPopup("scenes/carnival/ridesEmpty/","bonusQuestPopup.swf","MonsterCarnival","blocked_from_bonus","started_bonus_quest");
         super.init(container);
      }
      
      override protected function startBonusQuest() : void
      {
         super.startBonusQuest();
      }
   }
}

