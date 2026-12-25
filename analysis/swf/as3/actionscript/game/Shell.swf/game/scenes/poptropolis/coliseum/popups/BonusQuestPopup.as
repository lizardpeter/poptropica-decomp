package game.scenes.poptropolis.coliseum.popups
{
   import flash.display.DisplayObjectContainer;
   import game.scenes.poptropolis.PoptropolisEvents;
   import game.ui.elements.MultiStateButton;
   import game.ui.popup.BonusQuestBlockerPopup;
   
   public class BonusQuestPopup extends BonusQuestBlockerPopup
   {
      
      private var btnMembership:MultiStateButton;
      
      private var btnBeginQuest:MultiStateButton;
      
      private var campaign:String = "PoptropolisPromo";
      
      private var isMember:Boolean;
      
      private var events:PoptropolisEvents = new PoptropolisEvents();
      
      public function BonusQuestPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         var events:PoptropolisEvents = new PoptropolisEvents();
         super.configBonusQuestPopup("scenes/poptropolis/coliseum/","bonusQuestPopup.swf","PoptropolisPromo","blocked_from_bonus","bonus_started");
         super.init(container);
      }
      
      override protected function startBonusQuest() : void
      {
         super.shellApi.triggerEvent("beginBonusQuest");
         super.handleCloseClicked();
      }
   }
}

