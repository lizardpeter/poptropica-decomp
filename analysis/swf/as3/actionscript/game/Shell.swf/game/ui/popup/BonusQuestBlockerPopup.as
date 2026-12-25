package game.ui.popup
{
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.island.IslandEvents;
   import game.data.ui.ButtonSpec;
   import game.data.ui.TransitionData;
   import game.ui.elements.MultiStateButton;
   import game.ui.hud.HudPopBrowser;
   import game.util.DataUtils;
   
   public class BonusQuestBlockerPopup extends Popup
   {
      
      protected var _gCampaignName:String = "";
      
      protected var _events:IslandEvents;
      
      protected var _bonusBlockedEvent:String;
      
      protected var _bonusStartedEvent:String;
      
      private var _btnMembership:MultiStateButton;
      
      private var _btnBeginQuest:MultiStateButton;
      
      public function BonusQuestBlockerPopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      public function configBonusQuestPopup(groupPrefix:String = "", assetName:String = "", islandCampaignName:String = "", bonusBlockedEvent:String = "", bonusStartedEvent:String = "") : void
      {
         if(DataUtils.validString(groupPrefix))
         {
            super.groupPrefix = groupPrefix;
         }
         if(DataUtils.validString(assetName))
         {
            super.screenAsset = assetName;
         }
         if(DataUtils.validString(islandCampaignName))
         {
            _gCampaignName = islandCampaignName;
         }
         if(DataUtils.validString(bonusBlockedEvent))
         {
            _bonusBlockedEvent = bonusBlockedEvent;
         }
         if(DataUtils.validString(bonusStartedEvent))
         {
            _bonusStartedEvent = bonusStartedEvent;
         }
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         transitionIn = new TransitionData();
         transitionIn.duration = 0.3;
         transitionIn.startPos = new Point(0,-shellApi.viewportHeight);
         transitionOut = transitionIn.duplicateSwitch();
         darkenBackground = true;
         super.init(container);
         super.load();
      }
      
      override public function loaded() : void
      {
         super.preparePopup();
         this.layout.centerUI(screen.content);
         if(super.shellApi.profileManager.active.isMember)
         {
            super.screen.content.btnMembership.visible = false;
            super.screen.content.nonMemberText.visible = false;
            _btnBeginQuest = MultiStateButton.instanceFromButtonSpec(ButtonSpec.instanceFromInitializer({
               "displayObjectContainer":super.screen.content.btnBeginQuest,
               "pressAction":super.playClick,
               "clickHandler":clickBtnBeginQuest
            }));
         }
         else
         {
            super.shellApi.completeEvent(_bonusBlockedEvent);
            super.shellApi.track("BonusQuest","BonusQuestBlock","Impressions",_gCampaignName);
            super.screen.content.btnBeginQuest.visible = false;
            _btnMembership = MultiStateButton.instanceFromButtonSpec(ButtonSpec.instanceFromInitializer({
               "displayObjectContainer":super.screen.content.btnMembership,
               "pressAction":super.playClick,
               "clickHandler":clickBtnMembership
            }));
         }
         super.loadCloseButton();
         super.groupReady();
      }
      
      private function clickBtnMembership(e:MouseEvent) : void
      {
         super.shellApi.track("BonusQuest","BonusQuestBlock","Clicks",_gCampaignName);
         HudPopBrowser.buyMembership();
      }
      
      private function clickBtnBeginQuest(e:MouseEvent) : void
      {
         if(super.shellApi.checkEvent(_bonusBlockedEvent))
         {
            super.shellApi.track("BonusQuest","Started","Converted",_gCampaignName);
         }
         else
         {
            super.shellApi.track("BonusQuest","Started",null,_gCampaignName);
         }
         super.shellApi.completeEvent(_bonusStartedEvent);
         startBonusQuest();
      }
      
      protected function startBonusQuest() : void
      {
         super.handleCloseClicked();
      }
   }
}

