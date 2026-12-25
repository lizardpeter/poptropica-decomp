package game.adparts.parts
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.systems.AudioSystem;
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.AsyncErrorEvent;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import flash.events.NetStatusEvent;
   import flash.events.SecurityErrorEvent;
   import flash.geom.Rectangle;
   import flash.media.Video;
   import flash.net.NetConnection;
   import flash.net.NetStream;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.system.Capabilities;
   import game.adparts.parts.vpaid.VPAIDWrapper;
   import game.components.timeline.Timeline;
   import game.managers.ads.AdManager;
   import game.scene.template.SceneUIGroup;
   import game.util.PlatformUtils;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   import game.utils.AdUtils;
   
   public class AdVideo extends Component
   {
      
      public var pStatus:String = "";
      
      private var _group:Group;
      
      private var _container:MovieClip;
      
      private var _timeline:Timeline;
      
      private var _fsVideo:AdFullScreenVideo;
      
      private var _connection:NetConnection;
      
      private var _stream:NetStream;
      
      private var _videoPlayer:Video;
      
      private var _videoClip:DisplayObject;
      
      private var _videoUI:MovieClip;
      
      private var _videoWidth:int = 300;
      
      private var _videoHeight:int = 170;
      
      private var _videoFile:String;
      
      private var _videoFiles:Array;
      
      private var _videoDuration:int;
      
      private var _giveItemMale:Array;
      
      private var _giveItemFemale:Array;
      
      private var _videoNumber:int;
      
      private var _campaignName:String = "No Campaign";
      
      private var _choice:String = "Video";
      
      private var _clickURL:String = "";
      
      private var _impressionURL:String;
      
      private var _audioSystem:AudioSystem;
      
      private var _hasSequentialVideos:Boolean = false;
      
      private var _replay:Boolean = false;
      
      private var _vastEnabled:Boolean;
      
      private var _vastReady:Boolean;
      
      private var _vastReset:Boolean;
      
      private var _vastReplay:Boolean;
      
      private var _vastTagURL:String;
      
      private var _vastNextProgressEvent:int;
      
      private var _vastAutoPlay:Boolean;
      
      private var _vastAutoPlayClickEntity:Entity;
      
      private var _vastXML:XML;
      
      private var _vastXMLLoader:URLLoader;
      
      private var _vastVideoImpressionURLs:Array;
      
      private var _vastTrackVideoStartURLs:Array;
      
      private var _vastTrackVideoFirstQuartileURLs:Array;
      
      private var _vastTrackVideoMidpointURLs:Array;
      
      private var _vastTrackVideoThirdQuartileURLs:Array;
      
      private var _vastTrackVideoCompleteURLs:Array;
      
      private var _vastVideoClickTrackingURLs:Array;
      
      private var _vastVideoClickThroughURL:String;
      
      private var _VPAIDEnabled:Boolean;
      
      private var _VPAIDTagURL:String;
      
      private var _VPAIDFilteredTagURL:String;
      
      private var _VPAIDContainer:MovieClip;
      
      private var _VPAIDTagXML:XML;
      
      private var _VPAIDTagURLRequest:URLRequest;
      
      private var _VPAIDTagLoader:URLLoader;
      
      private var _VPAIDAdUrl:String;
      
      private var _VPAIDLoader:Loader;
      
      private var _VPAIDUrl:URLRequest;
      
      private var _VPAIDAdWrapper:VPAIDWrapper;
      
      private var _VPAIDLoadingClip:MovieClip;
      
      private var _VPAIDPauseOnPlay:Boolean;
      
      private const CARD_PREFIX:String = "hasAdItem_";
      
      private var _card:String;
      
      private var singleContainer:Boolean = false;
      
      public function AdVideo(entity:Entity, container:MovieClip, videoData:Object, group:Group)
      {
         var list:Array = null;
         var k:int = 0;
         var screen:MovieClip = null;
         super();
         _container = container;
         if(container.name == "videoContainer")
         {
            singleContainer = true;
         }
         if(entity)
         {
            _timeline = entity.get(Timeline);
         }
         _group = group;
         _vastEnabled = _VPAIDEnabled = false;
         if(videoData.width != null)
         {
            _videoWidth = int(videoData.width);
         }
         if(videoData.height != null)
         {
            _videoHeight = int(videoData.height);
         }
         if(videoData.videoFile != null)
         {
            if(videoData.videoFile.indexOf("VAST=") == 0)
            {
               _vastEnabled = true;
               _vastReady = false;
               _vastReset = false;
               _vastReplay = false;
               _vastAutoPlay = false;
               _vastTagURL = videoData.videoFile.substr(5);
               setupVAST();
            }
            if(videoData.videoFile.indexOf("VPAID=") == 0)
            {
               _VPAIDEnabled = true;
               _VPAIDPauseOnPlay = false;
               _VPAIDTagURL = videoData.videoFile.substr(6);
            }
            else
            {
               _videoFiles = videoData.videoFile.split(",");
            }
         }
         if(videoData.campaign_name != null)
         {
            _campaignName = videoData.campaign_name;
         }
         if(videoData.clickURL != null)
         {
            _clickURL = videoData.clickURL;
         }
         if(videoData.impressionURL != null)
         {
            _impressionURL = videoData.impressionURL;
         }
         if(videoData.endScreensText)
         {
            list = videoData.endScreensText.split(",");
            for(k = 0; k != list.length; )
            {
               screen = _container["endScreen" + (k + 1)];
               if(screen)
               {
                  screen.videoText.htmlText = list[k] + "<br />will play<br />next";
               }
               k++;
            }
         }
         if(videoData.giveItemMale != null)
         {
            _giveItemMale = videoData.giveItemMale.split(",");
         }
         if(videoData.giveItemFemale != null)
         {
            _giveItemFemale = videoData.giveItemFemale.split(",");
         }
         if(PlatformUtils.isMobileOS)
         {
            _fsVideo = new AdFullScreenVideo(group,true,notifyFullScreen);
            _fsVideo.clickURL = _clickURL;
            _fsVideo.campaignName = _campaignName;
            _fsVideo.showLikeButton = videoData.showLikeButton;
         }
         if(_timeline)
         {
            TimelineUtils.onLabel(entity,"end",fnDoneFade,false);
         }
         _group.shellApi.sceneManager.sceneLoaded.add(handleSceneLoaded);
      }
      
      private function handleSceneLoaded(group:Scene) : void
      {
         if(_giveItemMale)
         {
            triggerEarnedCards(_giveItemMale);
         }
         if(_giveItemFemale)
         {
            triggerEarnedCards(_giveItemFemale);
         }
      }
      
      private function triggerEarnedCards(cardArray:Array) : void
      {
         for each(var card:String in cardArray)
         {
            if(_group.shellApi.checkHasItem(card,"custom"))
            {
               _group.shellApi.triggerEvent("hasAdItem_" + card);
            }
         }
      }
      
      public function fnClick() : void
      {
         var sceneUIGroup:SceneUIGroup = null;
         var vReplayBtn:DisplayObject = null;
         var vURLBtn:DisplayObject = null;
         var vBtnRect:Rectangle = null;
         AdUtils.interactWithCampaign(_group,_campaignName);
         if(PlatformUtils.isMobileOS && !_group.shellApi.networkAvailable())
         {
            sceneUIGroup = _group.groupManager.getGroupById("ui") as SceneUIGroup;
            sceneUIGroup.askForConfirmation("You must be connected to the internet to continue.",sceneUIGroup.removeConfirm,sceneUIGroup.removeConfirm);
            return;
         }
         trace("Ad Video Click: old video container.");
         if(_audioSystem == null)
         {
            _audioSystem = AudioSystem(_group.getSystem(AudioSystem));
         }
         if(pStatus != "paused")
         {
            _videoNumber = 0;
            _videoFile = convertVideoURL(_videoFiles[_videoNumber]);
            if(_fsVideo)
            {
               _fsVideo.videoURL = _videoFile;
            }
            trace("Ad Video Player: playing video file: " + _videoFile);
            switch(pStatus)
            {
               case "":
                  pStatus = "start";
                  break;
               case "end":
                  vReplayBtn = _container.replayButton;
                  vURLBtn = _container.clickURLButton;
                  if(vReplayBtn != null)
                  {
                     vBtnRect = new Rectangle(vReplayBtn.x,vReplayBtn.y,vReplayBtn.scaleX * 10,vReplayBtn.scaleY * 10);
                     if(vBtnRect.contains(_container.mouseX,_container.mouseY))
                     {
                        pStatus = "replay";
                     }
                     else if(_clickURL)
                     {
                        AdManager.visitSponsorSite(_group.shellApi,_campaignName,triggerSponsorSite);
                     }
                  }
                  else if(vURLBtn != null)
                  {
                     vBtnRect = new Rectangle(vURLBtn.x,vURLBtn.y,vURLBtn.scaleX * 10,vURLBtn.scaleY * 10);
                     if(vBtnRect.contains(_container.mouseX,_container.mouseY))
                     {
                        if(_clickURL)
                        {
                           AdManager.visitSponsorSite(_group.shellApi,_campaignName,triggerSponsorSite);
                        }
                     }
                     else
                     {
                        pStatus = "replay";
                     }
                  }
                  else if(_clickURL)
                  {
                     AdManager.visitSponsorSite(_group.shellApi,_campaignName,triggerSponsorSite);
                  }
                  break;
               case "playing":
            }
         }
      }
      
      public function clickButton(entity:Entity) : void
      {
         var sceneUIGroup:SceneUIGroup = null;
         AdUtils.interactWithCampaign(_group,_campaignName);
         if(pStatus == "paused")
         {
            return;
         }
         if(PlatformUtils.isMobileOS && !_group.shellApi.networkAvailable())
         {
            sceneUIGroup = _group.groupManager.getGroupById("ui") as SceneUIGroup;
            sceneUIGroup.askForConfirmation("You must be connected to the internet to continue.",sceneUIGroup.removeConfirm,sceneUIGroup.removeConfirm);
            return;
         }
         var id:String = entity.get(Id).id;
         if(id.indexOf("clickURLButton") != -1)
         {
            if(_clickURL)
            {
               AdManager.visitSponsorSite(_group.shellApi,_campaignName,triggerSponsorSite);
            }
            return;
         }
         if(_VPAIDEnabled)
         {
            setupVpaid(entity);
            return;
         }
         if(_vastEnabled && !_vastReady)
         {
            return;
         }
         if(_vastReset)
         {
            _vastReady = false;
            _vastReset = false;
            _vastAutoPlayClickEntity = entity;
            _vastAutoPlay = true;
            setupVAST();
            return;
         }
         if(_vastEnabled)
         {
            _vastReset = true;
            _vastNextProgressEvent = 25;
         }
         if(_audioSystem == null)
         {
            _audioSystem = AudioSystem(_group.getSystem(AudioSystem));
         }
         _videoNumber = int(id.substr(id.length - 1));
         if(_videoNumber != 0)
         {
            _videoNumber--;
         }
         if(_videoNumber > _videoFiles.length - 1)
         {
            _videoNumber = _videoFiles.length - 1;
         }
         _videoFile = convertVideoURL(_videoFiles[_videoNumber]);
         trace("Ad Video Player: playing video " + (_videoNumber + 1) + " of " + _videoFiles.length + " : " + _videoFile);
         if(_fsVideo)
         {
            _fsVideo.videoURL = _videoFile;
         }
         if(id.indexOf("replayButton") != -1)
         {
            pStatus = "replay";
         }
         else
         {
            pStatus = "start";
            _group.removeEntity(entity);
         }
         showButtons(false);
      }
      
      private function showButtons(state:Boolean, fade:Boolean = true) : void
      {
         var entity:Entity = null;
         var i:int = 0;
         var suffix:String = null;
         var hasCurrentEndScreen:Boolean = false;
         var delay:Number = 0.5;
         if(!state)
         {
            fade = false;
         }
         for(i = 0; i != 5; )
         {
            if(!(!singleContainer && i != _videoNumber + 1))
            {
               suffix = String(i);
               if(i == 0)
               {
                  suffix = "";
               }
               entity = _group.getEntityById("clickURLButton" + suffix);
               if(entity)
               {
                  entity.get(Display).visible = state;
                  if(fade)
                  {
                     TweenUtils.globalFromTo(_group,entity.get(Display),delay,{"alpha":0},{"alpha":1},"clickURLButton" + suffix);
                  }
               }
               entity = _group.getEntityById("playButton" + suffix);
               if(entity)
               {
                  entity.get(Display).visible = state;
                  if(fade)
                  {
                     TweenUtils.globalFromTo(_group,entity.get(Display),delay,{"alpha":0},{"alpha":1},"playButton" + suffix);
                  }
               }
               else
               {
                  entity = _group.getEntityById("replayButton" + suffix);
                  if(entity)
                  {
                     entity.get(Display).visible = state;
                     if(fade)
                     {
                        TweenUtils.globalFromTo(_group,entity.get(Display),delay,{"alpha":0},{"alpha":1},"replayButton" + suffix);
                     }
                  }
               }
            }
            i++;
         }
         if(_hasSequentialVideos)
         {
            entity = _group.getEntityById("nextButton");
            if(entity)
            {
               if(state && _videoNumber == _videoFiles.length - 1)
               {
                  state = false;
               }
               entity.get(Display).visible = state;
               if(fade)
               {
                  TweenUtils.globalFromTo(_group,entity.get(Display),delay,{"alpha":0},{"alpha":1},"nextButton");
               }
            }
            hasCurrentEndScreen = false;
            for(i = 1; i != 5; )
            {
               entity = _group.getEntityById("endScreen" + i);
               if(entity)
               {
                  if(i == _videoNumber + 1)
                  {
                     hasCurrentEndScreen = true;
                     entity.get(Display).displayObject.visible = state;
                     entity.get(Display).visible = state;
                     if(fade)
                     {
                        TweenUtils.globalFromTo(_group,entity.get(Display),delay,{"alpha":0},{"alpha":1},"endScreen" + i);
                     }
                  }
                  else
                  {
                     entity.get(Display).displayObject.visible = false;
                     entity.get(Display).visible = false;
                  }
               }
               i++;
            }
            if(state && hasCurrentEndScreen)
            {
               entity = _group.getEntityById("replayButton");
               if(entity)
               {
                  entity.get(Display).visible = false;
               }
            }
         }
      }
      
      private function fnDoneFade() : void
      {
         pStatus = "end";
      }
      
      public function fnPlay(entity:Entity = null) : void
      {
         trace("AdVideo :: fnPlay : play called");
         if(_VPAIDEnabled)
         {
            return;
         }
         if(_videoFiles == null)
         {
            pStatus = "done";
            if(_timeline)
            {
               _timeline.gotoAndPlay("fade");
            }
            else
            {
               showButtons(true);
            }
         }
         else
         {
            showButtons(false);
            pStatus = "playing";
            if(_timeline)
            {
               _timeline.gotoAndStop("video");
            }
            if(_vastEnabled)
            {
               AdUtils.sendTrackingPixels(_group.shellApi,buildMultipleParameterString(_vastVideoImpressionURLs));
            }
            else
            {
               AdUtils.sendTrackingPixels(_group.shellApi,_impressionURL);
            }
            if(_fsVideo)
            {
               _fsVideo.play();
            }
            else
            {
               _connection = new NetConnection();
               _connection.addEventListener("netStatus",fnStatus);
               _connection.addEventListener("securityError",fnSecurityError);
               _connection.connect(null);
            }
         }
      }
      
      public function fnReplay() : void
      {
         if(_VPAIDEnabled)
         {
            return;
         }
         if(_vastEnabled || _hasSequentialVideos)
         {
            fnPlay();
            return;
         }
         if(_videoFiles == null)
         {
            pStatus = "done";
            if(_timeline)
            {
               _timeline.gotoAndPlay("fade");
            }
         }
         else
         {
            if(_timeline)
            {
               _timeline.gotoAndStop("video");
            }
            pStatus = "playing";
            _group.shellApi.triggerEvent("videoPlaying");
            if(_fsVideo)
            {
               _fsVideo.replay();
            }
            else
            {
               _connection = new NetConnection();
               _connection.addEventListener("netStatus",fnStatus);
               _connection.addEventListener("securityError",fnSecurityError);
               _connection.connect(null);
               _audioSystem.muteSounds();
            }
         }
      }
      
      private function fnStatus(aEvent:NetStatusEvent) : void
      {
         switch(aEvent.info.code)
         {
            case "NetConnection.Connect.Success":
               fnConnectStream();
               break;
            case "NetStream.Play.StreamNotFound":
               trace("Ad Video Player: Unable to locate video: " + _videoFile);
               _videoFile = null;
               pStatus = "done";
               if(_timeline)
               {
                  _timeline.gotoAndPlay("fade");
               }
               else
               {
                  showButtons(true);
               }
               break;
            case "NetStream.Play.Stop":
               fnVideoDone();
               break;
            case "NetStream.Seek.Complete":
               _videoPlayer.visible = true;
         }
      }
      
      private function fnConnectStream() : void
      {
         var videoURL:String = null;
         _stream = new NetStream(_connection);
         _stream.addEventListener("netStatus",fnStatus);
         _stream.addEventListener("asyncError",fnAsyncError);
         _stream.bufferTime = 0.1;
         var vMetaData:Object = {};
         vMetaData.onMetaData = fnMetaData;
         _stream.client = vMetaData;
         _videoPlayer = new Video(_videoWidth,_videoHeight);
         _videoClip = _container.addChild(_videoPlayer);
         _videoPlayer.attachNetStream(_stream);
         if(_videoFile.toLowerCase().indexOf("http") == -1)
         {
            videoURL = "http://" + _group.shellApi.siteProxy.fileHost + "/" + _videoFile;
            trace("Ad Video Player: Playing video url: " + videoURL);
            _stream.play(videoURL);
         }
         else
         {
            trace("Ad Video Player: Playing video url: " + _videoFile);
            _stream.play(_videoFile);
         }
         _audioSystem.muteSounds();
         _group.shellApi.triggerEvent("videoPlaying");
         if(_vastReplay || _replay)
         {
            if(_vastEnabled || _replay)
            {
               fnTrack("VideoReplayed");
               AdUtils.sendTrackingPixels(_group.shellApi,_impressionURL);
            }
         }
         else
         {
            fnTrack("VideoClicked");
            if(_vastEnabled)
            {
               _vastReplay = true;
            }
            _replay = true;
         }
      }
      
      private function notifyFullScreen(message:String) : void
      {
         switch(message)
         {
            case "not found":
               pStatus = "done";
               if(_timeline)
               {
                  _timeline.gotoAndPlay("fade");
               }
               else
               {
                  showButtons(true);
               }
               break;
            case "started":
               _group.shellApi.triggerEvent("videoPlaying");
               fnTrack("VideoClicked");
               break;
            case "quit":
               pStatus = "done";
               if(_timeline)
               {
                  _timeline.gotoAndPlay("fade");
               }
               else
               {
                  showButtons(true);
               }
               if(_hasSequentialVideos)
               {
                  updateSequentialVideos();
               }
               break;
            case "ended":
               fnVideoDone();
         }
      }
      
      private function fnVideoDone() : void
      {
         if(_vastEnabled)
         {
            AdUtils.sendTrackingPixels(_group.shellApi,buildMultipleParameterString(_vastTrackVideoCompleteURLs));
         }
         if(_group.hasOwnProperty("doneVideo"))
         {
            _group["doneVideo"]();
         }
         pStatus = "done";
         if(_timeline)
         {
            _timeline.gotoAndPlay("fade");
         }
         else
         {
            showButtons(true);
         }
         switch(_group.shellApi.profileManager.active.gender)
         {
            case "male":
            case null:
               if(_giveItemMale)
               {
                  _card = _giveItemMale[_videoNumber];
               }
               break;
            case "female":
               if(_giveItemFemale)
               {
                  _card = _giveItemFemale[_videoNumber];
               }
         }
         if(_card != null)
         {
            _group.shellApi.getItem(_card,"custom",true);
         }
         if(_fsVideo == null)
         {
            _videoPlayer.visible = false;
            _audioSystem.unMuteSounds();
         }
         _group.shellApi.triggerEvent("videoDone");
         fnTrack("VideoComplete");
         if(_hasSequentialVideos)
         {
            updateSequentialVideos();
         }
      }
      
      private function updateSequentialVideos() : void
      {
         _videoNumber++;
         if(_videoNumber == _videoFiles.length)
         {
            _videoNumber = 0;
         }
         _videoFile = convertVideoURL(_videoFiles[_videoNumber]);
         trace("AdVideo: next video will be " + _videoFile);
         if(_fsVideo)
         {
            _fsVideo.videoURL = _videoFile;
         }
      }
      
      private function triggerSponsorSite() : void
      {
         fnTrack("ClickToSponsor");
         if(_vastEnabled)
         {
            AdUtils.sendTrackingPixels(_group.shellApi,buildMultipleParameterString(_vastVideoClickTrackingURLs));
            AdUtils.openSponsorURL(_group.shellApi,_vastVideoClickThroughURL);
         }
         else
         {
            AdUtils.openSponsorURL(_group.shellApi,_clickURL);
         }
      }
      
      public function fnStop() : void
      {
         if(_fsVideo)
         {
            _fsVideo.stop();
         }
         else if(_stream != null)
         {
            if(_timeline)
            {
               _timeline.gotoAndStop("end");
            }
            else
            {
               showButtons(true,false);
            }
            pStatus = "end";
            _stream.pause();
            _videoPlayer.visible = false;
         }
      }
      
      public function fnPause() : void
      {
         if(_fsVideo)
         {
            _fsVideo.pause();
         }
         else if(_stream != null && pStatus == "playing")
         {
            pStatus = "paused";
            _stream.pause();
         }
         else if(_VPAIDEnabled && pStatus == "playing")
         {
            pStatus = "paused";
            _VPAIDAdWrapper.pauseAd();
         }
         else if(_VPAIDEnabled && (pStatus == "start" || pStatus == "replay"))
         {
            _VPAIDPauseOnPlay = true;
         }
      }
      
      public function fnUnpause() : void
      {
         if(_fsVideo)
         {
            _fsVideo.unpause();
         }
         else if(_stream != null && pStatus == "paused")
         {
            pStatus = "playing";
            _stream.resume();
         }
         else if(_VPAIDEnabled && pStatus == "paused")
         {
            pStatus = "playing";
            _VPAIDAdWrapper.resumeAd();
         }
      }
      
      public function fnDispose() : void
      {
         if(_fsVideo)
         {
            _fsVideo.dispose();
         }
         else
         {
            if(_stream != null)
            {
               _stream.close();
               _videoPlayer.visible = false;
            }
            if(_connection != null)
            {
               _connection.close();
            }
            if(_videoClip && _videoClip.parent)
            {
               _videoClip.parent.removeChild(_videoClip);
            }
            if(pStatus == "playing")
            {
               _audioSystem.unMuteSounds();
            }
            if(_VPAIDEnabled)
            {
               VPAIDDispose();
            }
         }
      }
      
      public function setSequentialVideos() : void
      {
         if(_videoFiles.length != 0)
         {
            _hasSequentialVideos = true;
         }
      }
      
      private function setupVAST() : void
      {
         var vastFetchURL:String = _vastTagURL;
         if(vastFetchURL.indexOf("[RANDOM]") != -1)
         {
            vastFetchURL = stringReplace(vastFetchURL,"[RANDOM]",String(Math.round(Math.random() * 10000)));
         }
         _vastXMLLoader = new URLLoader();
         _vastXMLLoader.load(new URLRequest(vastFetchURL));
         _vastXMLLoader.addEventListener("complete",loadedVAST);
      }
      
      private function loadedVAST(completeEvent:Event) : void
      {
         var i:int = 0;
         _vastXML = new XML(completeEvent.target.data);
         _vastVideoImpressionURLs = [];
         _vastTrackVideoStartURLs = [];
         _vastTrackVideoFirstQuartileURLs = [];
         _vastTrackVideoMidpointURLs = [];
         _vastTrackVideoThirdQuartileURLs = [];
         _vastTrackVideoCompleteURLs = [];
         _vastVideoClickTrackingURLs = [];
         for(i = 0; i < _vastXML.Ad.InLine.Impression.length(); )
         {
            _vastVideoImpressionURLs.push(_vastXML.Ad.InLine.Impression[i]);
            i++;
         }
         for(i = 0; i < _vastXML.Ad.InLine.Creatives.Creative.Linear.TrackingEvents.Tracking.(@event == "start").length(); )
         {
            _vastTrackVideoStartURLs.push(_vastXML.Ad.InLine.Creatives.Creative.Linear.TrackingEvents.Tracking.(@event == "start")[i]);
            i++;
         }
         for(i = 0; i < _vastXML.Ad.InLine.Creatives.Creative.Linear.TrackingEvents.Tracking.(@event == "firstQuartile").length(); )
         {
            _vastTrackVideoFirstQuartileURLs.push(_vastXML.Ad.InLine.Creatives.Creative.Linear.TrackingEvents.Tracking.(@event == "firstQuartile")[i]);
            i++;
         }
         for(i = 0; i < _vastXML.Ad.InLine.Creatives.Creative.Linear.TrackingEvents.Tracking.(@event == "midpoint").length(); )
         {
            _vastTrackVideoMidpointURLs.push(_vastXML.Ad.InLine.Creatives.Creative.Linear.TrackingEvents.Tracking.(@event == "midpoint")[i]);
            i++;
         }
         for(i = 0; i < _vastXML.Ad.InLine.Creatives.Creative.Linear.TrackingEvents.Tracking.(@event == "thirdQuartile").length(); )
         {
            _vastTrackVideoThirdQuartileURLs.push(_vastXML.Ad.InLine.Creatives.Creative.Linear.TrackingEvents.Tracking.(@event == "thirdQuartile")[i]);
            i++;
         }
         for(i = 0; i < _vastXML.Ad.InLine.Creatives.Creative.Linear.TrackingEvents.Tracking.(@event == "complete").length(); )
         {
            _vastTrackVideoCompleteURLs.push(_vastXML.Ad.InLine.Creatives.Creative.Linear.TrackingEvents.Tracking.(@event == "complete")[i]);
            i++;
         }
         for(i = 0; i < _vastXML.Ad.InLine.Creatives.Creative.Linear.VideoClicks.ClickTracking.length(); )
         {
            _vastVideoClickTrackingURLs.push(_vastXML.Ad.InLine.Creatives.Creative.Linear.VideoClicks.ClickTracking[i]);
            i++;
         }
         for(i = 0; i < _vastTrackVideoStartURLs.length; )
         {
            _vastVideoImpressionURLs.push(_vastTrackVideoStartURLs[i]);
            i++;
         }
         if(_impressionURL != null)
         {
            _vastVideoImpressionURLs.push(_impressionURL);
         }
         _vastVideoClickThroughURL = _vastXML.Ad.InLine.Creatives.Creative.Linear.VideoClicks.ClickThrough;
         _videoFiles = [];
         _videoFiles.push(_vastXML.Ad.InLine.Creatives.Creative.Linear.MediaFiles.MediaFile[0]);
         _vastReady = true;
         if(_vastAutoPlay)
         {
            _vastAutoPlay = false;
            clickButton(_vastAutoPlayClickEntity);
         }
      }
      
      public function checkProgressForVAST() : void
      {
         if(!_vastEnabled || _vastNextProgressEvent == 100)
         {
            return;
         }
         var videoPercentagePlayed:Number = _stream.time / _videoDuration * 100;
         if(videoPercentagePlayed > _vastNextProgressEvent)
         {
            switch(_vastNextProgressEvent)
            {
               case 25:
                  AdUtils.sendTrackingPixels(_group.shellApi,buildMultipleParameterString(_vastTrackVideoFirstQuartileURLs));
                  break;
               case 50:
                  AdUtils.sendTrackingPixels(_group.shellApi,buildMultipleParameterString(_vastTrackVideoMidpointURLs));
                  break;
               case 75:
                  AdUtils.sendTrackingPixels(_group.shellApi,buildMultipleParameterString(_vastTrackVideoThirdQuartileURLs));
            }
            _vastNextProgressEvent += 25;
         }
      }
      
      private function setupVpaid(entity:Entity) : void
      {
         var swfPath:String = null;
         if(_audioSystem == null)
         {
            _audioSystem = AudioSystem(_group.getSystem(AudioSystem));
         }
         var id:String = entity.get(Id).id;
         if(id.indexOf("replayButton") != -1)
         {
            pStatus = "replay";
         }
         else
         {
            pStatus = "start";
            _group.removeEntity(entity);
         }
         showButtons(false);
         if(pStatus == "start")
         {
            fnTrack("VideoClicked");
         }
         else
         {
            fnTrack("VideoReplayed");
         }
         _group.shellApi.triggerEvent("videoPlaying");
         if(!_VPAIDContainer)
         {
            _VPAIDContainer = new MovieClip();
            _container.addChild(_VPAIDContainer);
         }
         if(!_VPAIDLoadingClip)
         {
            swfPath = _group.shellApi.assetPrefix + "limited/Shared/VpaidLoadingClip.swf";
            _group.shellApi.loadFile(swfPath,VPAIDLoadingClipLoaded);
         }
         else
         {
            _VPAIDLoadingClip.visible = true;
            VPAIDLoadTag();
         }
      }
      
      private function VPAIDLoadingClipLoaded(clip:MovieClip) : void
      {
         _VPAIDLoadingClip = clip;
         _VPAIDLoadingClip.x = _videoWidth / 2;
         _VPAIDLoadingClip.y = _videoHeight / 2;
         _VPAIDLoadingClip.tagLoadingErrorMessage.visible = false;
         _VPAIDLoadingClip.adLoadingErrorMessage.visible = false;
         _container.addChild(_VPAIDLoadingClip);
         VPAIDLoadTag();
      }
      
      private function VPAIDLoadTag() : void
      {
         _VPAIDFilteredTagURL = _VPAIDTagURL.replace("RANDOM",Math.round(Math.random() * 10000).toString());
         _VPAIDTagURLRequest = new URLRequest(_VPAIDFilteredTagURL);
         _VPAIDTagLoader = new URLLoader();
         _VPAIDTagLoader.addEventListener("complete",VPAIDTagLoaded,false,0,true);
         _VPAIDTagLoader.addEventListener("error",VPAIDTagLoadError,false,0,true);
         _VPAIDTagLoader.load(_VPAIDTagURLRequest);
      }
      
      private function VPAIDTagLoaded(e:Event) : void
      {
         _VPAIDTagLoader.removeEventListener("complete",VPAIDTagLoaded);
         _VPAIDTagLoader.removeEventListener("error",VPAIDTagLoadError);
         _VPAIDTagXML = new XML(e.target.data);
         _VPAIDAdUrl = _VPAIDTagXML.Ad.InLine.Creatives.Creative.Linear.MediaFiles.MediaFile.toString();
         _VPAIDLoader = new Loader();
         _VPAIDUrl = new URLRequest(_VPAIDAdUrl);
         _VPAIDLoader.contentLoaderInfo.addEventListener("complete",VPAIDAdLoaded,false,0,true);
         _VPAIDLoader.contentLoaderInfo.addEventListener("error",VPAIDAdLoadError,false,0,true);
         _container.addChild(_VPAIDLoader);
         _VPAIDLoader.load(_VPAIDUrl);
      }
      
      private function VPAIDAdLoaded(e:Event) : void
      {
         _VPAIDLoader.contentLoaderInfo.removeEventListener("complete",VPAIDAdLoaded);
         _VPAIDLoader.contentLoaderInfo.removeEventListener("error",VPAIDAdLoadError);
         _VPAIDAdWrapper = new VPAIDWrapper(_VPAIDLoader.content);
         _VPAIDAdWrapper.addEventListener("AdImpression",VPAIDTrackAdImpression,false,0,true);
         _VPAIDAdWrapper.addEventListener("AdVideoComplete",VPAIDTrackAdVideoComplete,false,0,true);
         _VPAIDAdWrapper.addEventListener("AdLoaded",VPAIDAdReady,false,0,true);
         _VPAIDAdWrapper.addEventListener("AdStopped",endVPAIDAd,false,0,true);
         _VPAIDAdWrapper.handshakeVersion("1.0");
         _VPAIDAdWrapper.initAd(_videoWidth,_videoHeight,"normal",192,null,null);
      }
      
      private function VPAIDAdReady(e:*) : void
      {
         _VPAIDAdWrapper.removeEventListener("AdLoaded",VPAIDAdLoaded);
         _VPAIDLoadingClip.visible = false;
         if(pStatus == "disposed")
         {
            return;
         }
         _audioSystem.muteSounds();
         _VPAIDAdWrapper.startAd();
         if(_VPAIDPauseOnPlay)
         {
            _VPAIDPauseOnPlay = false;
            _VPAIDAdWrapper.pauseAd();
            pStatus = "paused";
         }
         else
         {
            pStatus = "playing";
         }
      }
      
      private function endVPAIDAd(e:*) : void
      {
         _VPAIDAdWrapper.removeEventListener("AdStopped",endVPAIDAd);
         _VPAIDAdWrapper.removeEventListener("AdImpression",VPAIDTrackAdImpression);
         _VPAIDAdWrapper.removeEventListener("AdVideoComplete",VPAIDTrackAdVideoComplete);
         _container.removeChild(_VPAIDLoader);
         _group.shellApi.triggerEvent("videoDone");
         fnTrack("VideoComplete");
         pStatus = "done";
         showButtons(true);
         _audioSystem.unMuteSounds();
         switch(_group.shellApi.profileManager.active.gender)
         {
            case "male":
            case null:
               if(_giveItemMale)
               {
                  _card = _giveItemMale[_videoNumber];
               }
               break;
            case "female":
               if(_giveItemFemale)
               {
                  _card = _giveItemFemale[_videoNumber];
               }
         }
         if(_card != null)
         {
            _group.shellApi.getItem(_card,"custom",true);
         }
      }
      
      private function VPAIDTagLoadError(e:ErrorEvent) : void
      {
         _VPAIDTagLoader.removeEventListener("complete",VPAIDTagLoaded);
         _VPAIDTagLoader.removeEventListener("error",VPAIDTagLoadError);
         _VPAIDLoadingClip.tagLoadingErrorMessage.visible = true;
      }
      
      private function VPAIDAdLoadError(e:ErrorEvent) : void
      {
         _VPAIDLoader.contentLoaderInfo.removeEventListener("complete",VPAIDAdLoaded);
         _VPAIDLoader.contentLoaderInfo.removeEventListener("error",VPAIDAdLoadError);
         _VPAIDAdWrapper.removeEventListener("AdImpression",VPAIDTrackAdImpression);
         _VPAIDAdWrapper.removeEventListener("AdVideoComplete",VPAIDTrackAdVideoComplete);
         _VPAIDLoadingClip.adLoadingErrorMessage.visible = true;
      }
      
      public function VPAIDTrackAdImpression(e:*) : void
      {
         fnTrack("VpaidAdImpression");
      }
      
      public function VPAIDTrackAdVideoComplete(e:*) : void
      {
         fnTrack("VpaidAdVideoComplete");
      }
      
      private function VPAIDDispose() : void
      {
         if(pStatus != "playing")
         {
            if(pStatus == "start" || pStatus == "replay")
            {
               pStatus = "disposed";
            }
            return;
         }
         _VPAIDAdWrapper.removeEventListener("AdStopped",endVPAIDAd);
         _VPAIDAdWrapper.removeEventListener("AdImpression",VPAIDTrackAdImpression);
         _VPAIDAdWrapper.removeEventListener("AdVideoComplete",VPAIDTrackAdVideoComplete);
         _container.removeChild(_VPAIDLoader);
         _VPAIDAdWrapper.stopAd();
      }
      
      private function fnMetaData(aMetaData:Object) : void
      {
         trace("Ad Video Player: Dimensions: " + aMetaData.width + " x " + aMetaData.height);
         _videoDuration = int(aMetaData.duration);
      }
      
      private function fnSecurityError(aEvent:SecurityErrorEvent) : void
      {
         trace("Ad Video Player: Security Error: " + aEvent);
      }
      
      private function fnAsyncError(aEvent:AsyncErrorEvent) : void
      {
         trace("Ad Video Player: Async Error: " + aEvent);
      }
      
      private function fnTrack(aEvent:String) : void
      {
         var videoArray:Array = null;
         var videoName:String = null;
         if(_campaignName != "No Campaign" && _videoFile != null)
         {
            videoArray = _videoFile.split("/");
            videoName = videoArray[videoArray.length - 1];
            videoName = videoName.substr(0,videoName.indexOf("."));
            AdManager(_group.shellApi.adManager).track(_campaignName,aEvent,_choice,videoName);
         }
         else if(_VPAIDEnabled)
         {
            AdManager(_group.shellApi.adManager).track(_campaignName,aEvent,_choice,"VPAID Video");
         }
      }
      
      private function stringReplace(block:String, find:String, replace:String) : String
      {
         return block.split(find).join(replace);
      }
      
      private function buildMultipleParameterString(parameters:Array) : String
      {
         var i:int = 0;
         if(parameters.length == 1)
         {
            return parameters[0];
         }
         var parameterString:String = "";
         for(i = 0; i < parameters.length; )
         {
            if(i > 0)
            {
               parameterString = parameterString.concat("&");
            }
            parameterString = parameterString.concat("var",String(i + 1),"=",parameters[i]);
            i++;
         }
         return parameterString;
      }
      
      private function convertVideoURL(videoURL:String) : String
      {
         var dotPos:int = 0;
         var dpi:Number = Capabilities.screenDPI;
         var maxDimension:Number = Math.max(Capabilities.screenResolutionX / dpi,Capabilities.screenResolutionY / dpi);
         if(maxDimension < 4)
         {
            trace("AdVideo: Use phone-size video for width " + maxDimension);
            dotPos = videoURL.lastIndexOf(".");
            videoURL = videoURL.substr(0,dotPos) + "_phone" + videoURL.substr(dotPos);
         }
         else
         {
            trace("AdVideo: Use tablet-size video for width " + maxDimension);
         }
         return videoURL;
      }
   }
}

