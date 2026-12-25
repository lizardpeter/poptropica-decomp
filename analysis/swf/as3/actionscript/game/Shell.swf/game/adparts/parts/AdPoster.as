package game.adparts.parts
{
   import ash.core.Component;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import game.components.timeline.Timeline;
   import game.data.ParamData;
   import game.data.ParamList;
   import game.data.TimedEvent;
   import game.data.ads.CampaignData;
   import game.managers.ads.AdManager;
   import game.scene.template.PhotoBoothGroup;
   import game.ui.popup.Popup;
   import game.ui.showItem.ShowItem;
   import game.util.ClassUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.utils.AdUtils;
   
   public class AdPoster extends Component
   {
      
      private var _group:DisplayGroup;
      
      private var _adManager:AdManager;
      
      private var _campaignName:String = "No Campaign";
      
      private var _event:String = "";
      
      private var _choice:String = "";
      
      private var _subChoice:String = "";
      
      private var _clickURL:String;
      
      private var _impressionURL:String;
      
      private var _giveItemMale:String;
      
      private var _giveItemFemale:String;
      
      private var _cards:Array;
      
      private var _cardCount:int;
      
      private var _enterQuest:String;
      
      private var _enterPhotoBooth:Boolean = false;
      
      private var _popupSwf:String;
      
      private var _className:String;
      
      private var _param1:String;
      
      private var _suppressSponsorClick:Boolean;
      
      private var _autoOpenPopup:Boolean = false;
      
      private var _autoOpenPopupSaveToggleButtons:Boolean;
      
      private var _autoOpenPopupTrackToggleButtons:Boolean;
      
      private var _gotoAndPlayTimeline:Timeline;
      
      private var _gotoAndPlayFrame:String;
      
      private var _gotoAndStopTimeline:Timeline;
      
      private var _gotoAndStopFrame:String;
      
      private var _gameClass:String;
      
      private var _gameID:String;
      
      private const CARD_PREFIX:String = "hasAdItem_";
      
      public function AdPoster(posterData:Object, group:DisplayGroup, hitContainer:DisplayObjectContainer)
      {
         var arr:Array = null;
         var clip:MovieClip = null;
         super();
         _group = group;
         if(posterData.campaign_name)
         {
            _campaignName = posterData.campaign_name;
         }
         if(posterData.event)
         {
            _event = posterData.event;
         }
         if(posterData.choice)
         {
            _choice = posterData.choice;
         }
         if(posterData.subchoice)
         {
            _subChoice = posterData.subchoice;
         }
         if(posterData.clickURL)
         {
            _clickURL = posterData.clickURL;
         }
         if(posterData.impressionURL)
         {
            _impressionURL = posterData.impressionURL;
         }
         if(posterData.giveItemMale)
         {
            _giveItemMale = posterData.giveItemMale;
         }
         if(posterData.giveItemFemale)
         {
            _giveItemFemale = posterData.giveItemFemale;
         }
         if(posterData.enterQuest)
         {
            _enterQuest = posterData.enterQuest;
         }
         if(posterData.enterPhotoBooth)
         {
            _enterPhotoBooth = posterData.enterPhotoBooth;
         }
         if(posterData.popupSwf)
         {
            _popupSwf = posterData.popupSwf;
         }
         if(posterData.className)
         {
            _className = posterData.className;
         }
         if(posterData.param1)
         {
            _param1 = posterData.param1;
         }
         if(posterData.suppressSponsorClick)
         {
            _suppressSponsorClick = posterData.suppressSponsorClick;
         }
         if(posterData.autoOpenPopupSaveToggleButtons)
         {
            _autoOpenPopupSaveToggleButtons = posterData.autoOpenPopupSaveToggleButtons;
         }
         if(posterData.autoOpenPopupTrackToggleButtons)
         {
            _autoOpenPopupTrackToggleButtons = posterData.autoOpenPopupTrackToggleButtons;
         }
         _gameClass = posterData.gameClass;
         _gameID = posterData.gameID;
         _adManager = AdManager(_group.shellApi.adManager);
         if(posterData.gotoAndPlay)
         {
            arr = posterData.gotoAndPlay.split(",");
            _gotoAndPlayFrame = arr[1];
            clip = hitContainer[arr[0]];
            if(clip)
            {
               _gotoAndPlayTimeline = TimelineUtils.convertClip(clip,group).get(Timeline);
               _gotoAndPlayTimeline.gotoAndStop(0);
            }
         }
         if(posterData.gotoAndStop)
         {
            arr = posterData.gotoAndStop.split(",");
            _gotoAndStopFrame = arr[1];
            clip = hitContainer[arr[0]];
            if(clip)
            {
               _gotoAndStopTimeline = TimelineUtils.convertClip(clip,group).get(Timeline);
               _gotoAndStopTimeline.gotoAndStop(0);
            }
         }
         if(posterData.autoOpenPopupClass && posterData.autoOpenPopupFile)
         {
            _autoOpenPopup = true;
            _className = posterData.autoOpenPopupClass;
            _popupSwf = posterData.autoOpenPopupFile;
            if(posterData.autoOpenPopupClickURL)
            {
               _clickURL = posterData.autoOpenPopupClickURL;
            }
         }
         if(_group.shellApi.profileManager.active.gender == "female")
         {
            if(_giveItemFemale)
            {
               _cards = _giveItemFemale.split(",");
            }
         }
         else if(_giveItemMale)
         {
            _cards = _giveItemMale.split(",");
         }
         trace("AdPoster: cards to be awarded: " + _cards);
         _group.shellApi.sceneManager.sceneLoaded.add(checkCards);
      }
      
      private function checkCards(scene:Group) : void
      {
         var i:int = 0;
         var cardID:String = null;
         if(_cards)
         {
            for(i = _cards.length - 1; i != -1; )
            {
               cardID = _cards[i];
               if(cardID.substr(0,1) == " ")
               {
                  cardID = cardID.substr(1);
               }
               if(_group.shellApi.checkHasItem(cardID,"custom"))
               {
                  trace("AdPoster: has card " + cardID);
                  _group.shellApi.triggerEvent("hasAdItem_" + cardID);
                  _cards.splice(i,1);
               }
               i--;
            }
         }
      }
      
      public function clickPoster(id:String) : void
      {
         AdUtils.interactWithCampaign(_group,_campaignName);
         if(_enterQuest)
         {
            if(_group.hasOwnProperty("loadGamePopup"))
            {
               _group["loadGamePopup"]("AdStartQuestPopup",_enterQuest);
            }
         }
         var awardCard:Boolean = false;
         if(_cards && _cards.length != 0)
         {
            trace("AdPoster: awarding cards: " + _cards);
            awardCard = true;
            _cardCount = _cards.length;
            SceneUtil.lockInput(_group,true);
            awardCards();
         }
         if(_event == "OpenedPopup")
         {
            openPopup();
         }
         if(_gotoAndPlayTimeline && _gotoAndPlayFrame)
         {
            _gotoAndPlayTimeline.gotoAndPlay(_gotoAndPlayFrame);
         }
         if(_gotoAndStopTimeline && _gotoAndStopFrame)
         {
            _gotoAndStopTimeline.gotoAndStop(_gotoAndStopFrame);
         }
         if(!awardCard)
         {
            postCardAwarding();
         }
      }
      
      private function awardCards(e:Event = null) : void
      {
         var cardID:String = null;
         var timedEvent:TimedEvent = null;
         if(_cards.length != 0)
         {
            cardID = _cards.shift();
            if(cardID.substr(0,1) == " ")
            {
               cardID = cardID.substr(1);
            }
            trace("AdPoster: awarding card " + cardID);
            _group.shellApi.getItem(cardID,"custom",true);
            _group.shellApi.triggerEvent("hasAdItem_" + cardID);
            timedEvent = new TimedEvent(0.25,1,awardCards);
            SceneUtil.addTimedEvent(_group,timedEvent);
            ShowItem(_group.getGroupById("showItemGroup")).transitionComplete.addOnce(gotCard);
         }
      }
      
      private function gotCard() : void
      {
         _cardCount--;
         if(_cardCount == 0)
         {
            postCardAwarding();
         }
      }
      
      private function postCardAwarding() : void
      {
         if(_enterPhotoBooth)
         {
            PhotoBoothGroup.enterPhotoBooth(_campaignName,_group.shellApi);
         }
         else if(_clickURL && !_suppressSponsorClick)
         {
            AdManager.visitSponsorSite(_group.shellApi,_campaignName,triggerSponsorSite);
         }
         if(_autoOpenPopup)
         {
            openPopup();
         }
         else
         {
            SceneUtil.lockInput(_group,false);
         }
      }
      
      private function triggerSponsorSite() : void
      {
         _adManager.track(_campaignName,"ClickToSponsor",_choice,_subChoice);
         AdUtils.openSponsorURL(_group.shellApi,_clickURL);
         AdUtils.sendTrackingPixels(_group.shellApi,_impressionURL);
      }
      
      private function openPopup() : void
      {
         if(_className == "game.scenes.custom.WishlistPopup")
         {
            SceneUtil.lockInput(_group,true);
            _group.pause(false);
         }
         else
         {
            SceneUtil.lockInput(_group,false);
         }
         if(_event == "OpenedPopup")
         {
            _adManager.track(_campaignName,_event,_choice,_subChoice);
         }
         else
         {
            _adManager.track(_campaignName,"OpenedPopupFromMainStreet");
         }
         var popupClass:Class = ClassUtils.getClassByName(_className);
         if(!popupClass)
         {
            trace("Error :: AdPoster : " + _className + " is not a valid class name.");
            return;
         }
         var popup:Popup = _group.shellApi.sceneManager.currentScene.addChildGroup(new popupClass()) as Popup;
         var paramList:ParamList = new ParamList();
         var paramData:ParamData = new ParamData();
         paramData.id = "param1";
         paramData.value = _param1;
         paramList.push(paramData);
         popup.setParams(paramList);
         popup.campaignData = new CampaignData();
         popup.campaignData.campaignId = _campaignName;
         popup.campaignData.clickURL = _clickURL;
         popup.campaignData.gameClass = _gameClass;
         popup.campaignData.gameID = _gameID;
         paramList = new ParamList();
         paramData = new ParamData();
         paramData.id = "clickURL";
         paramData.value = _clickURL;
         paramList.push(paramData);
         if(_autoOpenPopup)
         {
            paramData.id = "url1";
            paramData.value = _clickURL;
            paramList.push(paramData);
         }
         popup.campaignData.clickUrls = paramList;
         popup.campaignData.boycards = new Vector.<String>(_giveItemMale);
         popup.campaignData.girlcards = new Vector.<String>(_giveItemFemale);
         popup.data.swfPath = _popupSwf;
         if(_autoOpenPopupSaveToggleButtons)
         {
            popup.data.saveToggleButtons = true;
         }
         if(_autoOpenPopupTrackToggleButtons)
         {
            popup.data.trackToggleButtons = true;
         }
         popup.init(_group.shellApi.sceneManager.currentScene.overlayContainer);
      }
   }
}

