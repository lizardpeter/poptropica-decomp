package game.scenes.custom
{
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import game.adparts.parts.AdFullScreenVideo;
   import game.ui.popup.Popup;
   
   public class CardPlayMobileVideo extends Popup
   {
      
      private var _group:Group;
      
      private var _videoFile:String;
      
      private var _fsVideo:AdFullScreenVideo;
      
      public function CardPlayMobileVideo()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = false;
         super.init(container);
         super.remove();
         _group = super.shellApi.sceneManager.currentScene;
         _videoFile = super.data.video;
         _fsVideo = new AdFullScreenVideo(_group,true,notifyFullScreen);
         _fsVideo.clickURL = super.data.clickURL;
         _fsVideo.campaignName = super.campaignData.campaignId;
         _fsVideo.videoURL = _videoFile;
         _fsVideo.play();
         var videoArray:Array = _videoFile.split("/");
         var videoName:String = videoArray[videoArray.length - 1];
         _videoFile = videoName.substr(0,videoName.indexOf("."));
      }
      
      private function notifyFullScreen(message:String) : void
      {
         switch(message)
         {
            case "not found":
               disposeVideo();
               break;
            case "started":
               _group.shellApi.adManager.track(super.campaignData.campaignId,"VideoClicked","Video",_videoFile);
               break;
            case "quit":
               disposeVideo();
               break;
            case "ended":
               disposeVideo();
               _group.shellApi.adManager.track(super.campaignData.campaignId,"VideoComplete","Video",_videoFile);
         }
      }
      
      private function disposeVideo() : void
      {
         _fsVideo.dispose();
      }
   }
}

