package game.scene.template.ads
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import game.components.entity.Dialog;
   import game.components.entity.character.BitmapCharacter;
   import game.components.entity.character.CharacterProximity;
   import game.components.motion.TargetEntity;
   import game.components.motion.Threshold;
   import game.components.timeline.Timeline;
   import game.data.scene.SceneParser;
   import game.managers.ads.AdManager;
   import game.nodes.entity.character.NpcNode;
   import game.scene.template.PlatformerGameScene;
   import game.systems.motion.ThresholdSystem;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.TimelineUtils;
   import game.utils.AdUtils;
   
   public class AdSceneGroup extends AdBaseGroup
   {
      
      public static const CUSTOM_FILE_NAME:String = "custom.xml";
      
      public static const GROUP_ID:String = "AdSceneGroup";
      
      private var _campaignType:String;
      
      private var _customSceneXML:XML;
      
      private var _trackingData:Object;
      
      private var _npcDefaultDialog:Object;
      
      private var _interactiveClip:DisplayObjectContainer;
      
      private var _hasIntroAnimation:Boolean = false;
      
      private var _playedIntroAnimation:Boolean = false;
      
      private var _introAnimTimeline:Timeline;
      
      public var hasCustomDoor:Boolean = false;
      
      public function AdSceneGroup(container:DisplayObjectContainer = null, adManager:AdManager = null)
      {
         super(container,adManager);
         this.id = "AdSceneGroup";
      }
      
      public static function sortBitmapNPCs(npcNodes:NodeList, player:Entity) : void
      {
         var node:NpcNode = null;
         var charEntity:Entity = null;
         var clip:MovieClip = null;
         var depth:int = 0;
         var npcClip:MovieClip = null;
         var playerClip:MovieClip = MovieClip(player.get(Display).displayObject);
         var lowestDepth:int = playerClip.parent.getChildIndex(playerClip);
         var npcList:Array = [];
         node = npcNodes.head;
         while(node)
         {
            charEntity = node.entity;
            if(charEntity.get(BitmapCharacter) == null)
            {
               clip = MovieClip(charEntity.get(Display).displayObject);
               depth = clip.parent.getChildIndex(clip);
               if(depth < lowestDepth)
               {
                  lowestDepth = depth;
               }
            }
            else
            {
               npcList.push(charEntity);
            }
            node = node.next;
         }
         if(npcList.length != 0)
         {
            for each(var npc:Entity in npcList)
            {
               npcClip = MovieClip(npc.get(Display).displayObject);
               npcClip.parent.setChildIndex(npcClip,lowestDepth);
            }
         }
      }
      
      override public function prepAdGroup(scene:PlatformerGameScene) : Boolean
      {
         var choice:String = null;
         var vScene:String = null;
         var streetPath:String = null;
         super.prepAdGroup(scene);
         if(_parentScene.getGroupById("AdSceneGroup") == null)
         {
            _customSceneXML = _parentScene.getData("custom.xml");
            if(_customSceneXML != null)
            {
               if(_adManager.defaultOffMain)
               {
                  choice = _adManager.billboardType;
               }
               else
               {
                  choice = _adManager.mainStreetType;
               }
               if(_adManager.swappable)
               {
                  choice += " Swappable";
               }
               _adManager.track("AdInventory","AdSpotPresented",choice);
               _campaignType = _adManager.campaignStreetType;
               _adData = _adManager.getAdData(_campaignType,_adManager.offMain,true);
               if(_adData == null)
               {
                  vScene = ClassUtils.getNameByObject(_parentScene);
                  if(!_adManager.hasMainStreetAd() && vScene.indexOf("::AdMixed") != -1)
                  {
                     trace("AdSceneGroup: Fetching main street billboard instead of main street ad");
                     _campaignType = _adManager.billboardType;
                     _adData = _adManager.getAdData(_campaignType,false,true);
                  }
                  else if(_adManager.offMain)
                  {
                     trace("AdSceneGroup: Fetching main street billboard for billboard scene");
                     _adData = _adManager.getAdData(_campaignType,false,true);
                  }
               }
               if(_adData != null)
               {
                  trace("AdSceneGroup: display ad: campaign: " + _adData.campaign_name + ", type: " + _adData.campaign_type);
                  streetPath = "/";
                  switch(_adData.campaign_type)
                  {
                     case "Main Street":
                     case "Mobile Main Street":
                        streetPath = "/mainStreet/";
                        break;
                     case "Billboard":
                     case "Mobile Billboard":
                        streetPath = "/sideStreet/";
                  }
                  groupPrefix = "limited/" + _adData.campaign_name + streetPath;
                  if(!AppConfig.adsFromCMS)
                  {
                     _adManager.currentCampaignName = _adData.campaign_name;
                  }
                  super.loadFile("scene.xml",sceneXMLLoaded);
                  return true;
               }
               trace("AdSceneGroup error: AD data is null for type: " + _campaignType);
            }
            else
            {
               trace("AdSceneGroup: No custom.xml to support ad");
            }
         }
         return false;
      }
      
      override protected function sceneXMLLoaded(sceneXML:XML) : Boolean
      {
         var parser:SceneParser = null;
         if(super.sceneXMLLoaded(sceneXML))
         {
            _adManager.currentCampaignName = _adData.campaign_name;
            AdUtils.sendTrackingPixels(shellApi,_adData.impressionURL);
            _adManager.trackCampaign("AdImpression",_campaignType);
            parser = new SceneParser();
            _sceneData = parser.parse(sceneXML,shellApi);
            _parentScene.sceneDataManager.loadSceneConfiguration("scene.xml",groupPrefix,mergeSceneFiles);
            return true;
         }
         this.groupReady();
         return false;
      }
      
      private function mergeSceneFiles(files:Array) : void
      {
         setOffsets();
         _parentScene.sceneDataManager.mergeSceneFiles(files,groupPrefix,_parentScene.groupPrefix,mergeProcessor);
         var doorXML:XML = Scene(super.parent).getData("doors.xml");
         if(doorXML != null)
         {
            for each(var node:XML in doorXML.door)
            {
               if(DataUtils.getString(node.attribute("id")) == "customDoor")
               {
                  trace("AdSceneGroup: has customDoor");
                  hasCustomDoor = true;
                  break;
               }
            }
         }
         if(!hasCustomDoor)
         {
            _adManager.startActivityTimer();
         }
         this.groupReady();
      }
      
      private function setOffsets() : void
      {
         var x_offset:int = DataUtils.getNumber(_customSceneXML.offset.x);
         var y_offset:int = DataUtils.getNumber(_customSceneXML.offset.y);
         var vAdCustom:XML = getData("custom.xml");
         if(vAdCustom != null)
         {
            _adOffsetX = DataUtils.getNumber(vAdCustom.offset.x);
            _adOffsetY = DataUtils.getNumber(vAdCustom.offset.y);
         }
         if(_adOffsetY > 0)
         {
            _offsetX = x_offset - _adOffsetX;
            _offsetY = y_offset - _adOffsetY;
         }
         else
         {
            _offsetX = x_offset + _adOffsetX;
            _offsetY = y_offset + _adOffsetY;
         }
      }
      
      override protected function processClipByName(name:String, addedChild:MovieClip) : void
      {
         var entity:Entity = null;
         super.processClipByName(name,addedChild);
         var _loc4_:String = name;
         if("introAnimation" === _loc4_)
         {
            trace("AdSceneGroup: has intro animation");
            _hasIntroAnimation = true;
            entity = TimelineUtils.convertClip(addedChild,_parentScene);
            _introAnimTimeline = entity.get(Timeline);
            _introAnimTimeline.gotoAndStop(0);
         }
      }
      
      override protected function processInteractiveLayer(adFile:MovieClip) : void
      {
         var hotspotsXML:XML = null;
         var vHotSpotsData:Object = null;
         var videoGroup:AdVideoGroup = null;
         var posterGroup:AdPosterGroup = null;
         _interactiveClip = adFile;
         var trackingXML:XML = getData("tracking.xml",false);
         if(trackingXML == null)
         {
            trace("AdSceneGroup error: Missing tracking.xml");
         }
         else
         {
            hotspotsXML = getData("hotspots.xml",false);
            _trackingData = AdTrackingParser.parse(trackingXML);
            vHotSpotsData = AdHotSpotParser.parse(hotspotsXML);
            videoGroup = new AdVideoGroup();
            videoGroup.setupAdScene(_parentScene,adFile,_adData,vHotSpotsData,_trackingData);
            posterGroup = new AdPosterGroup();
            posterGroup.setupAdScene(_parentScene,adFile,_adData,vHotSpotsData,_trackingData);
         }
         if(_sceneData.data.indexOf("messageChanges.xml") != -1 && getData("messageChanges.xml") != null)
         {
            setupMessageChanges();
         }
      }
      
      public function processNPCs(group:Group) : void
      {
         var npcNodes:NodeList = super.systemManager.getNodeList(NpcNode);
         sortBitmapNPCs(npcNodes,shellApi.player);
         processAdNPC(npcNodes);
      }
      
      public function processAdNPC(npcNodes:NodeList) : void
      {
         var interaction:Interaction = null;
         var node:NpcNode = null;
         var charEntity:Entity = null;
         var charProximity:CharacterProximity = null;
         var threshold:Threshold = null;
         if(_trackingData)
         {
            node = npcNodes.head;
            while(node)
            {
               charEntity = node.entity;
               interaction = charEntity.get(Interaction);
               if(interaction)
               {
                  interaction.click.add(npcClicked);
               }
               else
               {
                  trace("AdSceneGroup Error: Bitmap NPC needs to have full path specified in npcs.xml: " + charEntity.get(Id).id);
               }
               if(charEntity.has(CharacterProximity))
               {
                  _npcDefaultDialog = charEntity.get(Dialog).current;
                  Dialog(charEntity.get(Dialog)).current = _npcDefaultDialog;
                  charProximity = charEntity.get(CharacterProximity);
                  threshold = new Threshold("x","<>",charEntity,charProximity.proximity);
                  threshold.entered.add(Command.create(triggerNpcProximity,charEntity));
                  threshold.exitted.add(Command.create(restoreNpcProximity,charEntity));
                  shellApi.player.add(threshold);
                  if(!_parentScene.getSystem(ThresholdSystem))
                  {
                     _parentScene.addSystem(new ThresholdSystem());
                  }
               }
               node = node.next;
            }
         }
      }
      
      private function npcClicked(charEntity:Entity) : void
      {
         AdUtils.interactWithCampaign(_parentScene,_adData.campaign_name);
         var vNode:Object = _trackingData[charEntity.get(Id).id];
         if(vNode != null)
         {
            _adManager.trackCampaign(vNode.event,vNode.choice,vNode.subchoice);
         }
         if(charEntity.has(CharacterProximity))
         {
            charEntity.get(Dialog).current = _npcDefaultDialog;
         }
      }
      
      private function triggerNpcProximity(charEntity:Entity) : void
      {
         var targetEntity:TargetEntity = shellApi.player.get(TargetEntity);
         if(targetEntity == null || targetEntity.active)
         {
            shellApi.triggerEvent("npcProximity");
            charEntity.get(Dialog).current = _npcDefaultDialog;
            if(_hasIntroAnimation && !_playedIntroAnimation)
            {
               _playedIntroAnimation = true;
               _introAnimTimeline.play();
            }
         }
      }
      
      private function restoreNpcProximity(charEntity:Entity) : void
      {
         if(charEntity != null && _npcDefaultDialog != null)
         {
            charEntity.get(Dialog).current = _npcDefaultDialog;
         }
      }
      
      private function setupMessageChanges() : void
      {
         trace("AdSceneGroup: setup message change");
         var vLoader:URLLoader = new URLLoader();
         var vRequest:URLRequest = new URLRequest("http://" + shellApi.siteProxy.gameHost + "/time.php");
         vLoader.load(vRequest);
         vLoader.addEventListener("complete",gotTime);
      }
      
      private function gotTime(aEvent:Event) : void
      {
         var targetLayer:String = null;
         var i:int = 0;
         var child:XML = null;
         var dateString:String = null;
         var layer:String = null;
         var dateArray:Array = null;
         var vTime:Number = NaN;
         var serverTime:Number = Number(aEvent.currentTarget.data) * 1000;
         var offset:Number = 5;
         var targetTime:Number = 0;
         var messageChangesXML:XML = getData("messageChanges.xml");
         if(messageChangesXML == null)
         {
            trace("AdSceneGroup: Can\'t find messageChanges.xml");
            return;
         }
         var children:XMLList = messageChangesXML.children();
         for(i = children.length() - 1; i != -1; )
         {
            child = children[i];
            dateString = String(child.attribute("date"));
            layer = String(child.attribute("layer"));
            if(dateString == "")
            {
               if(targetTime == 0)
               {
                  targetLayer = layer;
               }
            }
            else
            {
               dateArray = dateString.split("/");
               vTime = Date.UTC(dateArray[2],dateArray[0] - 1,dateArray[1],offset);
               if(vTime < serverTime && vTime > targetTime)
               {
                  targetTime = vTime;
                  targetLayer = layer;
                  trace("AdSceneGroup: Hours since last message change: " + (serverTime - vTime) / 3600000);
               }
            }
            i--;
         }
         if(_interactiveClip[targetLayer])
         {
            _parentScene.hitContainer[targetLayer].visible = true;
         }
      }
   }
}

