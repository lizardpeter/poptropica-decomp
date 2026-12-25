package game.scenes.lands.shared.popups
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.NetStatusEvent;
   import flash.media.Video;
   import flash.net.NetConnection;
   import flash.net.NetStream;
   import game.ui.popup.Popup;
   import org.osflash.signals.Signal;
   
   public class RealmsPopupVideo extends Popup
   {
      
      public var finishedVideo:Signal;
      
      private var _connection:NetConnection;
      
      private var _stream:NetStream;
      
      private var _videoPlayer:Video;
      
      private var _videoFile:String;
      
      public function RealmsPopupVideo(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/lands/shared/popups/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(["realmsPopupVideo.swf"]);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("realmsPopupVideo.swf",true) as MovieClip;
         super.layout.centerUI(super.screen.content);
         _connection = new NetConnection();
         _connection.addEventListener("netStatus",fnStatus);
         _connection.connect(null);
         super.loaded();
      }
      
      private function fnStatus(aEvent:NetStatusEvent) : void
      {
         switch(aEvent.info.code)
         {
            case "NetConnection.Connect.Success":
               fnConnectStream();
               break;
            case "NetStream.Play.StreamNotFound":
               trace("Video Player: Unable to locate video");
               break;
            case "NetStream.Play.Stop":
               endVideo();
         }
      }
      
      private function fnConnectStream() : void
      {
         _stream = new NetStream(_connection);
         _stream.addEventListener("netStatus",fnStatus);
         _stream.bufferTime = 3;
         var vMetaData:Object = {};
         _stream.client = vMetaData;
         _videoPlayer = new Video(960,640);
         super.screen.content.videoClip.addChild(_videoPlayer);
         _videoPlayer.attachNetStream(_stream);
         _videoFile = super.shellApi.assetPrefix + "scenes/lands/shared/popups/realms_intro.flv";
         _stream.play(_videoFile);
      }
      
      public function endVideo() : void
      {
         super.close();
      }
   }
}

