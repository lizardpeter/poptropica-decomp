package game.scene.template.ads
{
   import ash.core.Entity;
   import engine.components.Id;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.adparts.creators.AdPosterCreator;
   import game.utils.AdUtils;
   
   public class AdPosterGroup extends DisplayGroup
   {
      
      private var _adPosterCreator:AdPosterCreator;
      
      private var _adPosterArray:Vector.<Entity> = new Vector.<Entity>(0);
      
      public function AdPosterGroup(container:DisplayObjectContainer = null)
      {
         super(container);
         this.id = "AdPosterGroup";
      }
      
      override public function destroy() : void
      {
         _adPosterCreator = null;
      }
      
      public function setupAdScene(group:DisplayGroup, interactiveClip:DisplayObjectContainer, adData:Object, hotSpotsData:Object, trackingData:Object) : void
      {
         var vData:Object = null;
         var vPosterClip:MovieClip = null;
         var vPosterData:Object = null;
         var poster:Entity = null;
         this.groupPrefix = group.groupPrefix;
         this.container = group.container;
         this.groupContainer = interactiveClip;
         var vHasPoster:Boolean = false;
         for(var vID:String in hotSpotsData)
         {
            vData = hotSpotsData[vID];
            if(vData.type == "poster")
            {
               vPosterClip = interactiveClip[vID];
               if(vPosterClip)
               {
                  if(!vHasPoster)
                  {
                     vHasPoster = true;
                     group.addChildGroup(this);
                  }
                  if(_adPosterCreator == null)
                  {
                     _adPosterCreator = new AdPosterCreator();
                  }
                  vPosterData = {};
                  vPosterData.campaign_name = adData.campaign_name;
                  if(trackingData[vID])
                  {
                     vPosterData.event = trackingData[vID].event;
                     vPosterData.choice = trackingData[vID].choice;
                     vPosterData.subchoice = trackingData[vID].subchoice;
                  }
                  else
                  {
                     trace("AdPosterGroup :: error: can\'t find tracking data for " + vID);
                  }
                  if(vData.openUrlOnClick)
                  {
                     if(vData.openUrlOnClick == "clickURL")
                     {
                        vPosterData.clickURL = AdUtils.getCampaignValue(adData,vData.openUrlOnClick);
                     }
                     else
                     {
                        vPosterData.clickURL = vData.openUrlOnClick;
                     }
                  }
                  if(vData.impressionOnClick)
                  {
                     vPosterData.impressionURL = AdUtils.getCampaignValue(adData,vData.impressionOnClick);
                  }
                  if(vData.enterQuest)
                  {
                     vPosterData.enterQuest = vData.enterQuest;
                  }
                  if(vData.enterPhotoBooth)
                  {
                     vPosterData.enterPhotoBooth = vData.enterPhotoBooth;
                  }
                  vPosterData.giveItemMale = vData.giveItemMale;
                  vPosterData.giveItemFemale = vData.giveItemFemale;
                  vPosterData.popupSwf = vData.popup;
                  vPosterData.className = vData.className;
                  vPosterData.param1 = vData.param1;
                  vPosterData.suppressSponsorClick = vData.suppressSponsorClick;
                  vPosterData.autoOpenPopupClass = vData.autoOpenPopupClass;
                  vPosterData.autoOpenPopupFile = vData.autoOpenPopupFile;
                  vPosterData.autoOpenPopupSaveToggleButtons = vData.autoOpenPopupSaveToggleButtons;
                  vPosterData.autoOpenPopupTrackToggleButtons = vData.autoOpenPopupTrackToggleButtons;
                  vPosterData.autoOpenPopupClickURL = vData.autoOpenPopupClickURL;
                  vPosterData.gotoAndPlay = vData.gotoAndPlay;
                  vPosterData.gotoAndStop = vData.gotoAndStop;
                  vPosterData.gameClass = vData.gameClass;
                  vPosterData.gameID = vData.gameID;
                  poster = _adPosterCreator.create(group,vPosterClip,vPosterData,interactiveClip);
                  poster.add(new Id(vID));
               }
               else
               {
                  trace("AdPosterGroup :: error: Can\'t find poster for id " + vID);
               }
            }
         }
      }
   }
}

