package game.scenes.virusHunter.cityLeft
{
   import flash.display.DisplayObjectContainer;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.ui.popup.BonusQuestBlockerPopup;
   
   public class BonusQuestPopup extends BonusQuestBlockerPopup
   {
      
      public function BonusQuestPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         var events:VirusHunterEvents = new VirusHunterEvents();
         super.configBonusQuestPopup("scenes/virusHunter/cityLeft/","bonusQuestPopup.swf","Mocktropica","blocked_from_bonus","started_bonus_quest");
         super.init(container);
      }
      
      override protected function startBonusQuest() : void
      {
         super.shellApi.triggerEvent("beginBonusQuest");
         super.handleCloseClicked();
      }
   }
}

