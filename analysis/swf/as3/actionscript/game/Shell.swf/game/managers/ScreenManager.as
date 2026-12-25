package game.managers
{
   import com.poptropica.AppConfig;
   import engine.Manager;
   import engine.managers.GroupManager;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.StageVideoAvailabilityEvent;
   import flash.geom.Rectangle;
   import flash.system.Capabilities;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.ScreenEffects;
   
   public class ScreenManager extends Manager
   {
      
      public static const GAME_WIDTH:Number = 960;
      
      public static const GAME_HEIGHT:Number = 640;
      
      private var _stage:Stage;
      
      private var _container:Sprite;
      
      private var _backgroundContainer:Sprite;
      
      private var _sceneContainer:Sprite;
      
      private var _overlayContainer:Sprite;
      
      private var _devToolsContainer:Sprite;
      
      private var _stageVideoAvailable:Boolean;
      
      public function ScreenManager(param1:Stage)
      {
         super();
         _stage = param1;
         PerformanceUtils.stage = _stage;
         param1.addEventListener("stageVideoAvailability",onStageVideoAvail);
      }
      
      private function onStageVideoAvail(param1:StageVideoAvailabilityEvent) : void
      {
         trace("ScreenManager: stageVideoAvailable is: " + param1.availability);
         _stageVideoAvailable = param1.availability == "available";
      }
      
      override protected function construct() : void
      {
         super.construct();
         this.setupScreen();
      }
      
      private function setupScreen() : void
      {
         var _loc1_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc7_:Number = NaN;
         _container = new Sprite();
         _container.name = "shellContainer";
         stage.addChild(_container);
         var _loc5_:String = unescape(Capabilities.serverString);
         var _loc8_:Number = Number(_loc5_.split("&DP=",2)[1]);
         var _loc14_:Number = Capabilities.screenDPI;
         var _loc4_:Number = _stage.fullScreenWidth * 160 / _loc14_;
         var _loc10_:Number = _stage.fullScreenWidth / _loc14_;
         var _loc15_:Boolean = _stage.fullScreenWidth > _stage.fullScreenHeight;
         _stage.scaleMode = "noScale";
         _stage.align = "TL";
         if(_loc15_)
         {
            _loc1_ = 960;
            _loc12_ = 640;
            _loc2_ = Math.max(_stage.fullScreenWidth,_stage.fullScreenHeight);
            _loc7_ = Math.min(_stage.fullScreenWidth,_stage.fullScreenHeight);
         }
         else
         {
            _loc1_ = 640;
            _loc12_ = 960;
            _loc2_ = Math.min(_stage.fullScreenWidth,_stage.fullScreenHeight);
            _loc7_ = Math.max(_stage.fullScreenWidth,_stage.fullScreenHeight);
         }
         var _loc16_:Rectangle = new Rectangle(0,0,_loc1_,_loc12_);
         var _loc13_:Rectangle = new Rectangle(0,0,_loc2_,_loc7_);
         var _loc3_:Number = 1;
         var _loc6_:Rectangle = _loc16_.clone();
         var _loc11_:Number = 0;
         var _loc9_:Number = 0;
         if(AppConfig.mobile || AppConfig.debug && !PlatformUtils.inBrowser)
         {
            if(_loc13_.width / _loc13_.height > _loc16_.width / _loc16_.height)
            {
               _loc3_ = _loc13_.height / _loc16_.height;
               _loc6_.width = _loc13_.width / _loc3_;
               _loc11_ = Math.round((_loc6_.width - _loc16_.width) / 2);
            }
            else
            {
               _loc3_ = _loc13_.width / _loc16_.width;
               _loc6_.height = _loc13_.height / _loc3_;
               _loc9_ = Math.round((_loc6_.height - _loc16_.height) / 2);
            }
         }
         if(!AppConfig.mobile)
         {
            AppConfig.platformType = "desktop";
         }
         else if(_loc10_ > 4)
         {
            AppConfig.platformType = "tablet";
         }
         else
         {
            AppConfig.platformType = "mobile";
         }
         shellApi.viewportWidth = _loc16_.width + _loc11_ * 2;
         shellApi.viewportHeight = _loc16_.height + _loc9_ * 2;
         shellApi.viewportDeltaX = _loc11_ * 2;
         shellApi.viewportDeltaY = _loc9_ * 2;
         shellApi.viewportScale = _loc3_;
         _container.scaleX = _container.scaleY = _loc3_;
         createContainers(_container);
      }
      
      public function resize(param1:Number, param2:Number) : void
      {
         GroupManager(this.shellApi.getManager(GroupManager)).resize(param1,param2);
         _backgroundContainer.width = param1;
         _backgroundContainer.height = param2;
      }
      
      private function createContainers(param1:Sprite) : void
      {
         var _loc2_:ScreenEffects = new ScreenEffects();
         _backgroundContainer = _loc2_.createBox(shellApi.viewportWidth,shellApi.viewportHeight);
         _backgroundContainer.name = "backgroundContainer";
         param1.addChild(_backgroundContainer);
         _sceneContainer = new Sprite();
         _sceneContainer.name = "sceneContainer";
         param1.addChild(_sceneContainer);
         _sceneContainer.mouseEnabled = false;
         _overlayContainer = new Sprite();
         _overlayContainer.name = "overlayContainer";
         param1.addChild(_overlayContainer);
         _devToolsContainer = new Sprite();
         _devToolsContainer.name = "devToolsContainer";
         param1.addChild(_devToolsContainer);
      }
      
      public function get stage() : Stage
      {
         return this._stage;
      }
      
      public function get container() : Sprite
      {
         return _container;
      }
      
      public function get backgroundContainer() : Sprite
      {
         return _backgroundContainer;
      }
      
      public function get sceneContainer() : Sprite
      {
         return _sceneContainer;
      }
      
      public function get overlayContainer() : Sprite
      {
         return _overlayContainer;
      }
      
      public function get devToolsContainer() : Sprite
      {
         return _devToolsContainer;
      }
      
      public function get stageVideoAvailable() : Boolean
      {
         return _stageVideoAvailable;
      }
   }
}

