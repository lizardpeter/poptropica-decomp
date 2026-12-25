package game.ui.elements
{
   import flash.display.Loader;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.external.ExternalInterface;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   import flash.system.Security;
   import org.osflash.signals.Signal;
   
   public class PoptropicaYouTubePlayer extends Sprite
   {
      
      public static const DEFAULT_WIDESCREEN_WIDTH:Number = 854;
      
      public static const DEFAULT_ACADEMY_WIDTH:Number = 640;
      
      public static const DEFAULT_VIDEO_HEIGHT:Number = 480;
      
      private static const SECURITY_DOMAIN:String = "http://www.youtube.com";
      
      private static const CHROMELESS_PLAYER_URL:String = "http://www.youtube.com/apiplayer?version=3";
      
      private static const STATE_UNSTARTED:int = -1;
      
      private static const STATE_ENDED:int = 0;
      
      private static const STATE_PLAYING:int = 1;
      
      private static const STATE_PAUSED:int = 2;
      
      private static const STATE_BUFFERING:int = 3;
      
      private static const STATE_CUED:int = 5;
      
      public var isChromeless:Boolean = true;
      
      public var playerReady:Signal;
      
      private var playerLoader:Loader;
      
      private var player:Object;
      
      private var videoCode:String;
      
      private var videoURL:String;
      
      private var playerRect:Rectangle;
      
      public function PoptropicaYouTubePlayer()
      {
         super();
         size = new Rectangle(0,0,854,480);
         playerLoader = new Loader();
         playerLoader.contentLoaderInfo.addEventListener("init",playerLoaderInitHandler);
         Security.allowDomain("http://www.youtube.com");
         playerReady = new Signal();
      }
      
      public static function nameForState(param1:int) : String
      {
         var _loc3_:String = "unknown";
         var _loc2_:Array = ["ended","playing","paused","buffering","","cued"];
         if(-1 == param1)
         {
            _loc3_ = "unstarted";
         }
         else if(-1 < param1 && _loc2_.length > param1)
         {
            _loc3_ = _loc2_[param1];
         }
         return _loc3_;
      }
      
      public function get playerState() : int
      {
         return int(player.getPlayerState());
      }
      
      public function set size(param1:Rectangle) : void
      {
         var newSize:Rectangle = param1;
         playerRect = newSize;
         with(graphics)
         {
            clear();
            beginFill(0);
            drawRect(playerRect.left,playerRect.top,playerRect.width,playerRect.height);
         }
      }
      
      public function get videoID() : String
      {
         return videoCode;
      }
      
      public function set videoID(param1:String) : void
      {
         videoCode = param1;
         if(isChromeless)
         {
            videoURL = "http://www.youtube.com/apiplayer?version=3";
         }
         else
         {
            videoURL = "http://www.youtube.com/v/" + videoCode + "?version=3";
         }
         var _loc2_:URLRequest = new URLRequest(videoURL);
         playerLoader.load(_loc2_);
      }
      
      public function get percentLoaded() : Number
      {
         return player.getVideoLoadedFraction();
      }
      
      public function pausePlayer(param1:Boolean = true) : void
      {
         if(param1)
         {
            player.pauseVideo();
         }
         else
         {
            player.playVideo();
         }
      }
      
      public function destroy() : void
      {
         pausePlayer();
         playerReady.removeAll();
         player.destroy();
      }
      
      public function logWWW(... rest) : void
      {
         var _loc2_:String = rest.join(" ");
         if(ExternalInterface.available)
         {
            ExternalInterface.call("dbug",_loc2_);
         }
         trace(_loc2_);
      }
      
      private function playerLoaderInitHandler(param1:Event) : void
      {
         var mouseCatcher:Sprite;
         var event:Event = param1;
         event.currentTarget.removeEventListener("init",playerLoaderInitHandler);
         addChild(playerLoader);
         playerLoader.content.addEventListener("onReady",onPlayerReady);
         playerLoader.content.addEventListener("onError",onPlayerError);
         playerLoader.content.addEventListener("onStateChange",onPlayerStateChange);
         playerLoader.content.addEventListener("onPlaybackQualityChange",onVideoPlaybackQualityChange);
         mouseCatcher = new Sprite();
         with(mouseCatcher.graphics)
         {
            beginFill(0,0);
            drawRect(playerRect.left,playerRect.top,playerRect.width,playerRect.height);
         }
         addChild(mouseCatcher);
      }
      
      private function onPlayerReady(param1:Event) : void
      {
         player = playerLoader.content;
         player.setSize(playerRect.width,playerRect.height);
         player.x = playerRect.left;
         player.y = playerRect.top;
         player.cueVideoById(videoID);
         addEventListener("click",onVideoClick);
         playerReady.dispatch();
      }
      
      private function onPlayerError(param1:Event) : void
      {
         logWWW("Player error:",Object(param1).data);
      }
      
      private function onPlayerStateChange(param1:Event) : void
      {
         var _loc2_:int = int(Object(param1).data);
         trace("YouTube state is",nameForState(_loc2_));
         if(0 == _loc2_)
         {
            player.cueVideoById(videoID);
         }
      }
      
      private function onVideoPlaybackQualityChange(param1:Event) : void
      {
      }
      
      private function onVideoClick(param1:MouseEvent) : void
      {
         var _loc2_:Number = playerState;
         switch(_loc2_)
         {
            case 1:
            case 3:
               pausePlayer(true);
               break;
            case -1:
            case 2:
            case 0:
            case 5:
               pausePlayer(false);
         }
      }
   }
}

