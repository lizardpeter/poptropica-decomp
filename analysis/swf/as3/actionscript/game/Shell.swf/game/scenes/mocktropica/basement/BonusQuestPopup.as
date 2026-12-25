package game.scenes.mocktropica.basement
{
   import flash.display.DisplayObjectContainer;
   import game.scenes.mocktropica.MocktropicaEvents;
   import game.scenes.mocktropica.hangar.Hangar;
   import game.ui.popup.BonusQuestBlockerPopup;
   
   public class BonusQuestPopup extends BonusQuestBlockerPopup
   {
      
      public function BonusQuestPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         var events:MocktropicaEvents = new MocktropicaEvents();
         super.configBonusQuestPopup("scenes/mocktropica/basement/","bonusQuestPopup.swf","Mocktropica","blocked_from_bonus","started_bonus_quest");
         super.init(container);
      }
      
      override protected function startBonusQuest() : void
      {
         super.shellApi.loadScene(Hangar);
      }
   }
}

