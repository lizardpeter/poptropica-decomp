package game.scenes.virusHunter.pdcLab
{
   import flash.display.DisplayObjectContainer;
   import flash.events.NetStatusEvent;
   import flash.geom.Point;
   import flash.media.Video;
   import flash.net.NetConnection;
   import flash.net.NetStream;
   import game.data.ui.TransitionData;
   import game.ui.popup.Popup;
   import org.osflash.signals.Signal;
   
   public class VirusPopupVideo extends Popup
   {
      
      public var finishedVideo:Signal;
      
      private var _connection:NetConnection;
      
      private var _stream:NetStream;
      
      private var _videoPlayer:Video;
      
      private var _videoFile:String;
      
      public function VirusPopupVideo(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/virusHunter/pdcLab/";
         super.screenAsset = "virusPopupVideo.swf";
         super.init(container);
         super.load();
      }
      
      override public function loaded() : void
      {
         super.preparePopup();
         super.layout.centerUI(super.screen.content);
         _connection = new NetConnection();
         _connection.addEventListener("netStatus",fnStatus);
         _connection.connect(null);
         super.groupReady();
      }
      
      private function fnStatus(aEvent:NetStatusEvent) : void
      {
         switch(aEvent.info.code)
         {
            case "NetConnection.Connect.Success":
               fnConnectStream();
               break;
            case "NetStream.Play.StreamNotFound":
               trace("Ad Video Player: Unable to locate video");
               break;
            case "NetStream.Play.Stop":
               endVideo();
         }
      }
      
      private function fnConnectStream() : void
      {
         _stream = new NetStream(_connection);
         _stream.addEventListener("netStatus",fnStatus);
         _stream.bufferTime = 0.1;
         var vMetaData:Object = {};
         _stream.client = vMetaData;
         _videoPlayer = new Video(450,318);
         super.screen.content.videoClip.addChild(_videoPlayer);
         _videoPlayer.attachNetStream(_stream);
         _videoFile = super.shellApi.assetPrefix + "scenes/virusHunter/pdcLab/virusPSA_small.flv";
         _stream.play(_videoFile);
      }
      
      public function endVideo() : void
      {
         super.close();
      }
   }
}

