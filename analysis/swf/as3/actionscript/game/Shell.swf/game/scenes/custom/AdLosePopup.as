package game.scenes.custom
{
   import flash.display.DisplayObjectContainer;
   import game.managers.ads.AdManager;
   
   public class AdLosePopup extends AdBasePopup
   {
      
      public function AdLosePopup()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         _popupType = "Lose";
         super.init(container);
         AdManager(super.shellApi.adManager).track(super.campaignData.campaignId,"Lose",_trackingChoice);
         super.shellApi.completeEvent(_questName + "Completed");
      }
   }
}

