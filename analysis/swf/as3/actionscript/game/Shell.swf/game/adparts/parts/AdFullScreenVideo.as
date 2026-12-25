package game.adparts.parts
{
   import ash.core.Entity;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.group.Group;
   import engine.systems.AudioSystem;
   import flash.display.MovieClip;
   import flash.display.Stage;
   import flash.events.AsyncErrorEvent;
   import flash.events.NetStatusEvent;
   import flash.events.SecurityErrorEvent;
   import flash.events.StageVideoEvent;
   import flash.geom.Rectangle;
   import flash.media.StageVideo;
   import flash.media.Video;
   import flash.net.NetConnection;
   import flash.net.NetStream;
   import game.components.timeline.Timeline;
   import game.creators.ui.ButtonCreator;
   import game.data.TimedEvent;
   import game.managers.ads.AdManager;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.utils.AdUtils;
   
   public class AdFullScreenVideo
   {
      
      public static const NOT_FOUND:String = "not found";
      
      public static const STARTED:String = "started";
      
      public static const ENDED:String = "ended";
      
      public static const QUIT:String = "quit";
      
      private var _server:String;
      
      private var _useStageVideo:Boolean = false;
      
      private var _shellApi:ShellApi;
      
      private var _notify:Function;
      
      private var _group:Group;
      
      private var _stage:Stage;
      
      private var _stageChildren:int;
      
      private var _overlayLoaded:Boolean = false;
      
      private var _status:String;
      
      private var _audioSystem:AudioSystem;
      
      private var _hideShell:Boolean = true;
      
      private var _clickURL:String;
      
      private var _campaignName:String;
      
      private var _cancelButton:Entity;
      
      private var _showLikeButton:Boolean = false;
      
      private var _connected:Boolean = false;
      
      private var _replaying:Boolean = false;
      
      private var _timer:TimedEvent;
      
      private var _videoURL:String;
      
      private var _connection:NetConnection;
      
      private var _stream:NetStream;
      
      private var _stageVideo:StageVideo;
      
      private var _video:Video;
      
      private var _videoOverlay:MovieClip;
      
      private var _width:Number;
      
      private var _height:Number;
      
      private const _delay:int = 1;
      
      public function AdFullScreenVideo(group:Group, useStageVideo:Boolean = true, notify:Function = null)
      {
         super();
         _group = group;
         _shellApi = group.shellApi;
         _notify = notify;
         if(_shellApi.screenManager.stageVideoAvailable && useStageVideo)
         {
            trace("FullScreen Video: stage video available");
            _useStageVideo = true;
         }
         else
         {
            trace("FullScreen Video: stage video unavailable");
         }
         if(_shellApi.siteProxy)
         {
            _server = "http://" + _shellApi.siteProxy.fileHost + "/";
         }
         if(!PlatformUtils.isMobileOS && PlatformUtils.inBrowser)
         {
            _server = "/";
         }
      }
      
      public function play() : void
      {
         loadOverlay();
      }
      
      public function loadOverlay() : void
      {
         _stage = _shellApi.screenManager.sceneContainer.stage;
         _stageChildren = _stage.numChildren;
         _overlayLoaded = false;
         _shellApi.loadFile(_shellApi.assetPrefix + "ui/video/videoOverlay.swf",overlayLoaded);
      }
      
      private function overlayLoaded(asset:MovieClip) : void
      {
         _overlayLoaded = true;
         if(_useStageVideo)
         {
            _videoOverlay = MovieClip(_stage.addChild(asset));
            _videoOverlay.videoBack.visible = false;
         }
         else if(_hideShell)
         {
            _videoOverlay = MovieClip(_stage.addChild(asset));
         }
         else
         {
            _videoOverlay = MovieClip(_shellApi.screenManager.sceneContainer.addChild(asset));
            ButtonCreator.createButtonEntity(_videoOverlay.videoContainer,_group,swallowClicks,null,null,"arrow");
         }
         var rect:Rectangle = fitRectToDevice(960,640);
         _videoOverlay.x = rect.x;
         _videoOverlay.y = rect.y;
         _videoOverlay.scaleX = rect.width / 960;
         _videoOverlay.scaleY = rect.height / 640;
         _videoOverlay.visible = false;
         _videoOverlay.btnCancel.visible = false;
         _videoOverlay.confirmDialog.visible = false;
         ButtonCreator.createButtonEntity(_videoOverlay.btnClose,_group,videoQuit);
         if(_clickURL != "")
         {
            ButtonCreator.createButtonEntity(_videoOverlay.btnVisit,_group,showDialog);
         }
         else
         {
            _videoOverlay.btnVisit.visible = false;
         }
         _cancelButton = ButtonCreator.createButtonEntity(_videoOverlay.btnCancel,_group,hideDialog);
         _cancelButton.get(Display).visible = false;
         if(_showLikeButton)
         {
            ButtonCreator.createButtonEntity(_videoOverlay.btnLike,_group,likeVideo);
         }
         else
         {
            _videoOverlay.btnLike.visible = false;
         }
         if(!_connected)
         {
            _connected = true;
            _connection = new NetConnection();
            _connection.addEventListener("netStatus",fnStatus);
            _connection.addEventListener("securityError",fnSecurityError);
            _connection.connect(null);
         }
         else
         {
            _videoOverlay.visible = true;
            if(_useStageVideo)
            {
               _stageVideo.attachNetStream(_stream);
            }
            else
            {
               _video.attachNetStream(_stream);
            }
            _stream.play(_server + _videoURL);
            _audioSystem.muteSounds();
            showShell(false);
         }
      }
      
      private function fnStatus(aEvent:NetStatusEvent) : void
      {
         trace("FullScreen Video Player: status: " + aEvent.info.code);
         switch(aEvent.info.code)
         {
            case "NetConnection.Connect.Success":
               connectStream();
               break;
            case "NetStream.Play.StreamNotFound":
               trace("FullScreen Video Player: Unable to locate video: " + _videoURL);
               dispose();
               if(Boolean(_notify))
               {
                  _notify("not found");
               }
               break;
            case "NetStream.Play.Fail":
               videoDone();
               break;
            case "NetStream.Play.Stop":
               videoDone();
               break;
            case "NetStream.Seek.Complete":
         }
      }
      
      private function connectStream() : void
      {
         _status = "playing";
         _stream = new NetStream(_connection);
         _stream.addEventListener("netStatus",fnStatus);
         _stream.addEventListener("asyncError",fnAsyncError);
         _stream.bufferTime = 0.4;
         var vMetaData:Object = {};
         vMetaData.onMetaData = fnMetaData;
         _stream.client = vMetaData;
         _videoOverlay.visible = true;
         if(_useStageVideo)
         {
            _stageVideo = _stage.stageVideos[0];
            _stageVideo.addEventListener("renderState",onRender);
            _stageVideo.attachNetStream(_stream);
         }
         else
         {
            _video = new Video(_shellApi.viewportWidth,_shellApi.viewportHeight);
            _videoOverlay.videoContainer.addChild(_video);
            _video.attachNetStream(_stream);
         }
         showShell(false);
         _stream.play(_server + _videoURL);
         trace("FullScreen Video Player: Playing video: " + _server + _videoURL);
         _audioSystem = AudioSystem(_group.getSystem(AudioSystem));
         _audioSystem.muteSounds();
         if(Boolean(_notify))
         {
            _notify("started");
         }
      }
      
      public function replay() : void
      {
         _status = "playing";
         _replaying = true;
         loadOverlay();
      }
      
      public function stop() : void
      {
         if(_stream != null)
         {
            _stream.pause();
            _status = "ended";
         }
      }
      
      public function pause() : void
      {
         if(_stream != null && _status == "playing")
         {
            _status == "paused";
            _stream.pause();
         }
      }
      
      public function unpause() : void
      {
         if(_stream != null && _status == "paused")
         {
            _status == "playing";
            _stream.resume();
         }
      }
      
      private function videoDone() : void
      {
         cleanup();
         if(Boolean(_notify))
         {
            _notify("ended");
         }
      }
      
      private function videoQuit(entity:Entity) : void
      {
         if(_videoOverlay.confirmDialog.visible)
         {
            hideDialog();
         }
         if(_stream)
         {
            _stream.pause();
         }
         cleanup();
         if(Boolean(_notify))
         {
            _notify("quit");
         }
      }
      
      private function cleanup() : void
      {
         if(_useStageVideo)
         {
            _stageVideo.attachNetStream(null);
         }
         else
         {
            _video.attachNetStream(null);
         }
         commonCleanup();
         _status = "ended";
      }
      
      public function dispose(entity:Entity = null) : void
      {
         if(_stream != null)
         {
            _stream.close();
         }
         if(_connection != null)
         {
            _connection.close();
         }
         commonCleanup();
      }
      
      private function commonCleanup() : void
      {
         if(_overlayLoaded && _videoOverlay)
         {
            _videoOverlay.parent.removeChild(_videoOverlay);
            _videoOverlay = null;
            _overlayLoaded = false;
         }
         showShell(true);
         if(_status == "playing")
         {
            _audioSystem.unMuteSounds();
         }
      }
      
      private function showDialog(entity:Entity) : void
      {
         if(PlatformUtils.isMobileOS && !_shellApi.networkAvailable())
         {
            return;
         }
         _videoOverlay.confirmDialog.visible = true;
         _cancelButton.get(Display).visible = true;
         _timer = SceneUtil.addTimedEvent(_group,new TimedEvent(1,1,onTimeout),"leavingPop");
      }
      
      private function onTimeout() : void
      {
         hideDialog();
         var videoArray:Array = _videoURL.split("/");
         var videoName:String = videoArray[videoArray.length - 1];
         videoName = videoName.substr(0,videoName.indexOf("."));
         AdManager(_shellApi.adManager).track(_campaignName,"ClickToSponsor","VideoOverlay",videoName);
         AdUtils.openSponsorURL(_shellApi,_clickURL);
      }
      
      private function hideDialog(btnEntity:Entity = null) : void
      {
         _videoOverlay.confirmDialog.visible = false;
         _cancelButton.get(Display).visible = false;
         _timer.stop();
         _timer = null;
         if(_status == "ended")
         {
            cleanup();
         }
      }
      
      private function likeVideo(entity:Entity) : void
      {
         entity.get(Timeline).gotoAndStop(1);
         var videoArray:Array = _videoURL.split("/");
         var videoName:String = videoArray[videoArray.length - 1];
         videoName = videoName.substr(0,videoName.indexOf("."));
         AdManager(_shellApi.adManager).track(_campaignName,"LikeVideo","VideoOverlay",videoName);
      }
      
      private function fitRectToDevice(width:Number, height:Number) : Rectangle
      {
         var scale:Number = NaN;
         var targetProportions:Number = _stage.fullScreenWidth / _stage.fullScreenHeight;
         var destProportions:Number = width / height;
         var x:Number = 0;
         var y:Number = 0;
         if(destProportions >= targetProportions)
         {
            scale = _stage.fullScreenWidth / width;
            width *= scale;
            height *= scale;
            y = (_stage.fullScreenHeight - height) / 2;
         }
         else
         {
            scale = _stage.fullScreenHeight / height;
            width *= scale;
            height *= scale;
            x = (_stage.fullScreenWidth - width) / 2;
         }
         return new Rectangle(x,y,width,height);
      }
      
      private function fitRectToOverlay(width:Number, height:Number) : Rectangle
      {
         var scale:Number = NaN;
         var targetProportions:Number = 1.5;
         var destProportions:Number = width / height;
         var x:Number = 0;
         var y:Number = 0;
         if(destProportions >= targetProportions)
         {
            scale = 960 / width;
            width *= scale;
            height *= scale;
            y = (640 - height) / 2;
         }
         else
         {
            scale = 640 / height;
            width *= scale;
            height *= scale;
            x = (960 - width) / 2;
         }
         if(_videoOverlay)
         {
            return new Rectangle(_videoOverlay.x + x * _videoOverlay.scaleX,_videoOverlay.y + y * _videoOverlay.scaleY,width * _videoOverlay.scaleX,height * _videoOverlay.scaleY);
         }
         trace(this," :: ERROR :: fitRectToOverlay : _videoOverlay was null, needs to be defined.");
         return null;
      }
      
      private function swallowClicks(entity:Entity) : void
      {
      }
      
      private function showShell(state:Boolean) : void
      {
         var i:int = 0;
         if(_useStageVideo || _hideShell)
         {
            for(i = 0; i != _stageChildren; )
            {
               _stage.getChildAt(i).visible = state;
               i++;
            }
         }
      }
      
      private function onRender(aEvent:StageVideoEvent) : void
      {
         trace("FullScreen Video Player: Render video: " + _width + "," + _height);
         _stageVideo.viewPort = fitRectToOverlay(_width,_height);
      }
      
      private function fnMetaData(aMetaData:Object) : void
      {
         var rect:Rectangle = null;
         trace("FullScreen Video Player: Dimensions: " + aMetaData.width + " x " + aMetaData.height);
         _width = aMetaData.width;
         _height = aMetaData.height;
         if(!_useStageVideo)
         {
            rect = fitRectToDevice(_width,_height);
            _video.x = rect.x;
            _video.y = rect.y;
            _video.width = rect.width;
            _video.height = rect.height;
         }
      }
      
      private function fnSecurityError(aEvent:SecurityErrorEvent) : void
      {
         trace("FullScreen Video Player: Security Error: " + aEvent);
      }
      
      private function fnAsyncError(aEvent:AsyncErrorEvent) : void
      {
         trace("FullScreen Video Player: Async Error: " + aEvent);
      }
      
      public function set videoURL(videoFile:String) : void
      {
         _videoURL = PlatformUtils.isAndroid ? videoFile.replace(".flv",".m4v") : videoFile;
      }
      
      public function set clickURL(sponsorURL:String) : void
      {
         _clickURL = sponsorURL;
      }
      
      public function set campaignName(campaign:String) : void
      {
         _campaignName = campaign;
      }
      
      public function set showLikeButton(state:Boolean) : void
      {
         _showLikeButton = state;
      }
   }
}

