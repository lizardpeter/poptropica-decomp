package game.scene.template.ads
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Interaction;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.character.BitmapCharacter;
   import game.components.entity.character.Character;
   import game.data.ads.AdData;
   import game.data.ads.CampaignData;
   import game.managers.ads.AdManager;
   import game.nodes.entity.character.NpcNode;
   import game.proxy.browser.AdProxyUtils;
   import game.scene.template.PlatformerGameScene;
   import game.scene.template.SceneUIGroup;
   import game.scenes.custom.AdAnimPopup;
   import game.scenes.custom.AdPopup;
   import game.scenes.custom.questGame.QuestGame;
   import game.scenes.custom.questInterior.QuestInterior;
   import game.ui.popup.Popup;
   import game.util.ClassUtils;
   import game.utils.AdUtils;
   
   public class AdInteriorScene extends PlatformerGameScene
   {
      
      public var trackingData:Object;
      
      public var brandedClips:Array;
      
      private var _adData:AdData;
      
      private var _campaignName:String;
      
      private var _isMMQ:Boolean = false;
      
      private var _adManager:AdManager;
      
      private var _sceneName:String;
      
      private var _interiorBaseName:String;
      
      private var _brandingRemoved:Boolean = false;
      
      public function AdInteriorScene()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         _adManager = AdManager(super.shellApi.adManager);
         _adData = _adManager.getCurrentAdData();
         if(_adData && _adData.campaign_type.indexOf("Mobile Ad Island") != -1)
         {
            trace("AdInteriorScene :: is MMQ interior");
            _isMMQ = true;
         }
         if(_adData == null)
         {
            trace("AdInteriorScene :: no campaign data, pulling from LSO");
            AdProxyUtils.getCampaignFromCustomIsland(_adManager);
            _adData = _adManager.getAdData(_adManager.mainStreetType,true,false,"Custom");
         }
         if(_adData != null)
         {
            _campaignName = _adData.campaign_name;
            _adData.videoFile = _adData.campaign_file2;
            _interiorBaseName = AdUtils.convertNameToQuest(_campaignName);
            if(this is QuestGame)
            {
               _sceneName = _interiorBaseName + "_Game" + _adManager.questSuffix;
            }
            else
            {
               _sceneName = _interiorBaseName + "_Interior";
            }
            trace("AdInteriorScene :: scene name: " + _sceneName);
            super.groupPrefix = "scenes/limited/" + _sceneName + "/";
            super.init(container);
         }
         else
         {
            trace("AdInteriorScene :: error: no data for ad interior street: " + _campaignName);
         }
      }
      
      override protected function addGroups() : void
      {
         var i:int = 0;
         var clip:DisplayObject = null;
         var vHotSpotsData:Object = null;
         var videoGroup:AdVideoGroup = null;
         var posterGroup:AdPosterGroup = null;
         super.addGroups();
         var hasBranding:Boolean = false;
         var videoList:Array = [];
         for(i = this.hitContainer.numChildren - 1; i != -1; )
         {
            clip = this.hitContainer.getChildAt(i);
            if(clip.name.toLowerCase().indexOf("branded") != -1)
            {
               hasBranding = true;
               if(brandedClips == null)
               {
                  brandedClips = [];
               }
               brandedClips.push(clip);
            }
            else if(clip.name.indexOf("videoContainer") != -1)
            {
               videoList.push(clip);
            }
            i--;
         }
         if(hasBranding)
         {
            for each(var video:MovieClip in videoList)
            {
               brandedClips.push(video);
            }
            AdUtils.interactWithCampaign(this,_campaignName);
         }
         _adManager.currentCampaignName = _campaignName;
         _adManager.track(_campaignName,"EnteredScene",_sceneName);
         if(_adManager.isInterior && !_adManager.wasInterior && this is QuestInterior)
         {
            _adManager.returnToInterior = false;
            trace("AdInteriorScene: first time in interior");
            if(_isMMQ)
            {
               _adManager.track(_campaignName,"EnteredAdIsland",_sceneName);
            }
            else
            {
               _adManager.track(_campaignName,"EnteredFromIsland",_sceneName);
            }
            _adManager.startActivityTimer(true);
         }
         var vXML:XML = super.getData("tracking.xml",false);
         if(vXML == null)
         {
            trace("AdInteriorScene :: error: missing tracking.xml");
         }
         else
         {
            trackingData = AdTrackingParser.parse(vXML);
            vXML = super.getData("hotspots.xml",false);
            vHotSpotsData = AdHotSpotParser.parse(vXML);
            videoGroup = new AdVideoGroup();
            videoGroup.setupAdScene(this,_hitContainer,_adData,vHotSpotsData,trackingData);
            posterGroup = new AdPosterGroup();
            posterGroup.setupAdScene(this,_hitContainer,_adData,vHotSpotsData,trackingData);
         }
      }
      
      override protected function allCharactersLoaded() : void
      {
         var node:NpcNode = null;
         var npcNodes:NodeList = super.systemManager.getNodeList(NpcNode);
         if(trackingData != null)
         {
            node = npcNodes.head;
            while(node)
            {
               node.entity.get(Interaction).click.add(npcClicked);
               node = node.next;
            }
         }
         super.allCharactersLoaded();
         AdSceneGroup.sortBitmapNPCs(super.systemManager.getNodeList(NpcNode),super.shellApi.player);
      }
      
      private function npcClicked(clickedEntity:Entity) : void
      {
         var id:String = null;
         var vNode:Object = null;
         if(trackingData != null)
         {
            if(clickedEntity.get(Character))
            {
               id = clickedEntity.get(Character).id;
            }
            if(clickedEntity.get(BitmapCharacter))
            {
               id = clickedEntity.get(BitmapCharacter).id;
            }
            if(id)
            {
               vNode = trackingData[id];
               if(vNode != null)
               {
                  _adManager.trackCampaign(vNode.event,vNode.choice,vNode.subchoice);
               }
            }
         }
      }
      
      public function loadGamePopup(className:String, suffix:String = "", returnX:Number = 0, returnY:Number = 0) : void
      {
         if(suffix == null)
         {
            suffix = _adManager.questSuffix;
         }
         else
         {
            if(suffix == "true")
            {
               suffix = "";
            }
            _adManager.questSuffix = suffix;
         }
         trace("AdInterior: loadPopup suffix: " + suffix);
         var popupClass:Class = ClassUtils.getClassByName("game.scenes.custom." + className);
         var sceneUIGroup:SceneUIGroup = SceneUIGroup(super.groupManager.getGroupById("ui"));
         var popup:Object = Popup(popupClass(sceneUIGroup.addChildGroup(new popupClass())));
         popup.campaignData = new CampaignData();
         popup.campaignData.campaignId = _adData.campaign_name;
         popup.campaignData.clickURL = _adData.clickURL;
         popup.campaignData.gameID = suffix;
         popup.init(sceneUIGroup.groupContainer);
         if(returnY != 0)
         {
            popup.setReturnPos(returnX,returnY);
         }
      }
      
      public function loadPopup(swfPath:String, callback:Function = null) : void
      {
         var popupClass:Class = ClassUtils.getClassByName("game.scenes.custom.AdPopup");
         var sceneUIGroup:SceneUIGroup = SceneUIGroup(super.groupManager.getGroupById("ui"));
         var popup:AdPopup = AdPopup(sceneUIGroup.addChildGroup(new popupClass(sceneUIGroup.groupContainer,_adData)));
         popup.init(sceneUIGroup.groupContainer);
         if(Boolean(callback))
         {
            popup.popupRemoved.addOnce(callback);
         }
      }
      
      public function loadAnimPopup(swfPath:String, callback:Function = null) : void
      {
         var popupClass:Class = ClassUtils.getClassByName("game.scenes.custom.AdAnimPopup");
         var sceneUIGroup:SceneUIGroup = SceneUIGroup(super.groupManager.getGroupById("ui"));
         var popup:AdAnimPopup = AdAnimPopup(sceneUIGroup.addChildGroup(new popupClass(sceneUIGroup.groupContainer,swfPath)));
         popup.init(sceneUIGroup.groupContainer);
         if(Boolean(callback))
         {
            popup.popupRemoved.addOnce(callback);
         }
      }
      
      public function removeBranding() : void
      {
         var adVideoGroup:DisplayGroup = null;
         if(!_brandingRemoved)
         {
            _adData.unbranded = true;
            for each(var clip:MovieClip in brandedClips)
            {
               trace("Branding: remove branding: " + clip.name);
               clip.visible = false;
               clip.y += 99999;
            }
            adVideoGroup = shellApi.groupManager.getGroupById("AdVideoGroup") as DisplayGroup;
            if(adVideoGroup)
            {
               if(adVideoGroup.hasOwnProperty("removeAll"))
               {
                  adVideoGroup["removeAll"]();
               }
            }
         }
      }
      
      public function get adData() : AdData
      {
         return _adData;
      }
      
      public function get questName() : String
      {
         return _interiorBaseName;
      }
   }
}

