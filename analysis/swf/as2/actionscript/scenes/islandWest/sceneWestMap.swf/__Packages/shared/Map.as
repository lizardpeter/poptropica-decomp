class shared.Map
{
   var dispatchEvent;
   var mBackgroundContainer;
   var mBaseScope;
   var mCenterNode;
   var mContainer;
   var mHud;
   var mHudContainer;
   var mKeyListener;
   var mLastLocation;
   var mMapContainer;
   var mMapGrid;
   var mPlayerDistanceFromCenter;
   var mTutorialEvents;
   var mVirtualCamera;
   var mPaused = false;
   var mAllowMessages = false;
   static var EXTERNAL_ASSET_PREFIX = "scenes/islandWest/";
   var MAP_WIDTH = 1280;
   var MAP_HEIGHT = 960;
   var GRID_WIDTH = 25;
   var GRID_HEIGHT = 25;
   var MAP_INIT_X = 0;
   var MAP_INIT_Y = 0;
   var DEFAULT_PLAYER_START_X = 2;
   var DEFAULT_PLAYER_START_Y = 35;
   static var STAGE_WIDTH = com.poptropica.models.PopModelConst.gameplayWidth;
   static var STAGE_HEIGHT = com.poptropica.models.PopModelConst.gameplayHeight;
   function Map(baseScope, scope)
   {
      utils.Logger.log("Map :: init : " + baseScope + " : " + scope);
      this.mBaseScope = baseScope;
      this.mContainer = scope.createEmptyMovieClip("TopDownContainer",scope.getNextHighestDepth());
      this.mMapContainer = this.mContainer.createEmptyMovieClip("map",this.mContainer.getNextHighestDepth());
      this.mBackgroundContainer = this.mMapContainer.createEmptyMovieClip("backgroundContainer",this.mMapContainer.getNextHighestDepth());
      this.mHudContainer = this.mContainer.createEmptyMovieClip("hudContainer",this.mContainer.getNextHighestDepth());
      this.mMapGrid = new shared.MapGrid(this.mMapContainer);
      var _loc2_ = this.mHudContainer.attachMovie("hudClip","hudClip",this.mHudContainer.getNextHighestDepth());
      this.mHud = new shared.Hud(this.mBaseScope,this.mHudContainer,_loc2_,this);
      this.mHud.initPointer(this.mBaseScope.pointer);
      mx.events.EventDispatcher.initialize(this);
   }
   function createPlayer()
   {
   }
   function resetPlayer()
   {
   }
   function respawnPlayer()
   {
      this.resetPlayer();
   }
   function exitMap()
   {
      this.dispatchEvent({type:"ExitMap"});
   }
   function start()
   {
      this.update();
      this.beginGame();
   }
   function beginGame()
   {
      this.mBackgroundContainer.onPress = Delegate.create(this,this.mapPressEvent);
      this.mBackgroundContainer.onMouseUp = Delegate.create(this,this.mapReleaseEvent);
      this.mBackgroundContainer.onRollOver = Delegate.create(this,this.setDefaultCursor);
      this.mKeyListener = new Object();
      this.mKeyListener.onKeyDown = Delegate.create(this,this.keyPressEvent);
      this.mKeyListener.onKeyUp = Delegate.create(this,this.keyReleaseEvent);
      Key.addListener(this.mKeyListener);
      this.mContainer.onEnterFrame = Delegate.create(this,this.update);
   }
   function pauseGame(pause)
   {
      if(pause == undefined)
      {
         pause = true;
      }
      this.mPaused = pause;
   }
   function setTutorialEvents(events)
   {
      this.mTutorialEvents = events;
   }
   function setDefaultCursor()
   {
      this.mHud.setPointer("target");
   }
   function setUICursor()
   {
      this.mHud.setPointer("click");
   }
   function checkTutorialEvent(eventName)
   {
      var _loc2_ = this.mTutorialEvents[eventName];
      if(!_loc2_.complete && this.mAllowMessages)
      {
         this.dispatchEvent({type:"TutorialEvent",event:eventName});
         this.mTutorialEvents[eventName].complete = true;
      }
   }
   function checkTutorialEventComplete(eventName)
   {
      return this.mTutorialEvents[eventName].complete;
   }
   function allowMessages(allow)
   {
      if(allow == undefined)
      {
         allow = true;
      }
      this.mAllowMessages = allow;
   }
   function getPlayerStartingPosition()
   {
      var _loc3_;
      var _loc2_;
      if(this.mLastLocation != undefined)
      {
         _loc2_ = this.mMapGrid.getClosestNodeAtDistance(_loc3_,1);
      }
      if(_loc2_ == undefined || _loc2_ == null)
      {
         _loc2_ = new flash.geom.Point(this.DEFAULT_PLAYER_START_X,this.DEFAULT_PLAYER_START_Y);
      }
      return _loc2_;
   }
   function update()
   {
      if(!this.mPaused)
      {
         this.mPlayerDistanceFromCenter = this.mVirtualCamera.followTarget();
         this.updateVisibleNodes();
      }
   }
   function updateVisibleNodes(forceUpdate)
   {
      var _loc2_ = this.mMapGrid.getCenterNode();
      if(!this.mCenterNode.equals(_loc2_) || forceUpdate)
      {
         this.mMapGrid.displayNodesInRange(_loc2_);
         this.mCenterNode = _loc2_.clone();
      }
   }
   function doTrackingEvent(choice, subChoice)
   {
      trace("this :: doTrackingEvent( " + arguments + " )");
      this.mBaseScope.trackCampaign("","MapEvent",choice,subChoice);
   }
   function popup(path)
   {
      this.mBaseScope.popup(path,true);
      this.setUICursor();
   }
   function updatePlayerPosition()
   {
   }
   function mapPressEvent()
   {
      if(this.mPaused)
      {
      }
   }
   function mapReleaseEvent()
   {
      if(this.mPaused)
      {
      }
   }
   function keyPressEvent()
   {
      if(!this.mPaused)
      {
         if(Key.getCode() == 32)
         {
         }
      }
   }
   function keyReleaseEvent()
   {
      if(!this.mPaused)
      {
         if(Key.getCode() == 32)
         {
         }
      }
   }
   function makeBitmap(source_mc, cont, mc_width, mc_height, transparent, fill, scale)
   {
      if(!scale)
      {
         scale = 1;
      }
      var _loc8_ = Math.ceil(mc_width / 2800);
      var _loc9_ = Math.ceil(mc_height / 2800);
      var _loc5_ = Math.ceil(mc_width / _loc8_);
      var _loc6_ = Math.ceil(mc_height / _loc9_);
      var _loc4_ = new flash.geom.Matrix();
      _loc4_.scale(scale,scale);
      var _loc7_;
      var _loc3_;
      var _loc2_ = 0;
      var _loc1_;
      while(_loc2_ < _loc8_)
      {
         _loc1_ = 0;
         while(_loc1_ < _loc9_)
         {
            _loc7_ = new flash.display.BitmapData(_loc5_,_loc6_,transparent,fill);
            _loc3_ = cont.createEmptyMovieClip("mc" + _loc2_ + "_" + _loc1_,_loc2_ + _loc1_ * _loc8_);
            _loc3_.attachBitmap(_loc7_,1);
            _loc4_.tx = (- _loc2_) * _loc5_;
            _loc4_.ty = (- _loc1_) * _loc6_;
            _loc7_.draw(source_mc,_loc4_);
            _loc3_._x = _loc2_ * _loc5_;
            _loc3_._y = _loc1_ * _loc6_;
            _loc1_ = _loc1_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      source_mc.removeMovieClip();
   }
   static function get viewWidth()
   {
      return STAGE_WIDTH;
   }
   static function get viewHeight()
   {
      return STAGE_HEIGHT;
   }
}
