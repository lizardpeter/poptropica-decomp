class horse.HorseMap extends shared.Map
{
   var dispatchEvent;
   var mBackgroundContainer;
   var mBaseScope;
   var mFlockContainer;
   var mFlockManager;
   var mForegroundContainer;
   var mHorseManager;
   var mHud;
   var mHudContainer;
   var mLasso;
   var mMapContainer;
   var mMapGrid;
   var mPlayerContainer;
   var mTerrainLayer;
   var mTimer;
   var mVirtualCamera;
   var mWinTimer = null;
   var mLock = false;
   var mTotalCowsCorralled = 0;
   var MIN_COWS_TO_CORRAL = 3;
   var BACKGROUND_ASSET = "background";
   var FOREGROUND_ASSET = "foreground";
   var TERRAIN_ASSET = "collision";
   function HorseMap(baseScope, scope, playerPositionX, playerPositionY)
   {
      super(baseScope,scope,this.mMapGrid);
      mx.events.EventDispatcher.initialize(this);
      this.mTimer = new FrameTimer();
      this.MAP_WIDTH = 4000;
      this.MAP_HEIGHT = 4000;
      this.GRID_WIDTH = 40;
      this.GRID_HEIGHT = 40;
      this.mMapGrid.createMap(this.MAP_WIDTH,this.MAP_HEIGHT,this.GRID_WIDTH,this.GRID_HEIGHT);
      this.mVirtualCamera = new shared.VirtualCamera(this.mMapContainer,shared.Map.STAGE_WIDTH,shared.Map.STAGE_HEIGHT,0,0,this.MAP_WIDTH,this.MAP_HEIGHT);
      var _loc5_ = this.mMapContainer.attachMovie(this.BACKGROUND_ASSET,"background",this.mMapContainer.getNextHighestDepth());
      this.makeBitmap(_loc5_,this.mBackgroundContainer,_loc5_._width,_loc5_._height,true,16777215);
      this.mFlockContainer = this.mMapContainer.createEmptyMovieClip("flock",this.mMapContainer.getNextHighestDepth());
      this.mTerrainLayer = this.mMapContainer.attachMovie(this.TERRAIN_ASSET,"collision",this.mMapContainer.getNextHighestDepth());
      this.mTerrainLayer._visible = false;
      this.mPlayerContainer = this.mMapContainer.createEmptyMovieClip("player",this.mMapContainer.getNextHighestDepth());
      var _loc4_ = this.mMapContainer.attachMovie(this.FOREGROUND_ASSET,"foreground",this.mMapContainer.getNextHighestDepth());
      this.mForegroundContainer = this.mMapContainer.createEmptyMovieClip("backgroundContainer",this.mMapContainer.getNextHighestDepth());
      this.makeBitmap(_loc4_,this.mForegroundContainer,_loc4_._width,_loc4_._height,true,16777215);
      this.mFlockManager = new shared.FlockManager(this.mFlockContainer,this.mMapGrid,this.mMapContainer);
      this.mFlockManager.addEventListener("ElementInPosition",Delegate.create(this,this.cowCorralledEvent));
      this.mFlockManager.createFlock(new flash.geom.Point(1600,1300),3,3,["TopDown/assets/cow.swf"],"TopDown/assets/cow.swf",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(3000,1600),3,3,["TopDown/assets/cow.swf"],"TopDown/assets/cow.swf",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(500,2400),3,3,["TopDown/assets/cow.swf"],"TopDown/assets/cow.swf",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(600,400),3,3,["TopDown/assets/cow.swf"],"TopDown/assets/cow.swf",300,300);
      this.createPlayer(playerPositionX,playerPositionY);
      this.mHud.fadeIn();
      this.mHud.setTimerAssets(this.mHudContainer.hudClip.timerBackground,this.mHudContainer.hudClip.time);
      this.mHud.addEventListener("TimesUp",Delegate.create(this,this.timesUpEvent));
      utils.Logger.log("HorseMap created : " + arguments,utils.Logger.ALL);
   }
   function createPlayer(playerPositionX, playerPositionY)
   {
      this.mHorseManager = new horse.HorseManager(this.mMapContainer,this.mPlayerContainer,playerPositionX,playerPositionY);
      this.mHorseManager.addEventListener("PlayerReachedLocation",Delegate.create(this,this.playerReachedLocationEvent));
      var _loc2_ = this.mHorseManager.getPlayer();
      var _loc3_ = _loc2_.getClip();
      this.mVirtualCamera.setTarget(this.mMapContainer,_loc3_);
      this.mFlockManager.setAvoidTargetElement(_loc2_);
      this.mFlockManager.setHerding(true);
      this.mLasso = new horse.Lasso(this.mPlayerContainer,_loc2_,this.mFlockManager);
   }
   function resetPlayer()
   {
      this.pauseGame(false);
      this.mHorseManager.resetPlayerPosition();
      this.mHud.fadeIn();
      this.mTimer.setTimer(0.5,Delegate.create(this,this.resetCameraRate));
   }
   function start()
   {
      super.start();
      this.mHudContainer.hudClip.totalCows.text = "0/" + this.MIN_COWS_TO_CORRAL;
      this.mHud.startTimer(150000);
   }
   function exitMap(position, scene)
   {
      this.dispatchEvent({type:"ExitMap",position:position,scene:scene});
   }
   function update()
   {
      if(!this.mPaused)
      {
         super.update();
         this.mHorseManager.update();
         this.mHorseManager.checkTerrainHits(this.mTerrainLayer.wall);
         this.mHorseManager.checkWaterHits(this.mTerrainLayer.water);
         this.mHorseManager.checkFenceHits(this.mTerrainLayer.fence);
         this.mFlockManager.update();
         this.mFlockManager.checkTerrainHits(this.mTerrainLayer.wall,false);
         this.mFlockManager.checkTerrainHits(this.mTerrainLayer.fence,true);
         this.mLasso.update();
         this.mHud.updatePlayerMapPosition(shared.MapGrid.convertToGridPosition(this.mHorseManager.getPlayerPosition()));
      }
   }
   function mapPressEvent()
   {
      if(!this.mPaused && !this.mLock)
      {
         this.mHorseManager.mousePressEvent();
      }
   }
   function mapReleaseEvent()
   {
      if(!this.mPaused && !this.mLock)
      {
         this.mHorseManager.mouseReleaseEvent();
      }
   }
   function keyPressEvent()
   {
      if(!this.mPaused && !this.mLock)
      {
         if(Key.getCode() == 32)
         {
            this.mHorseManager.spacePressEvent();
            this.mLasso.triggerStateChange();
         }
      }
   }
   function keyReleaseEvent()
   {
      if(!this.mPaused && !this.mLock)
      {
         if(Key.getCode() == 32)
         {
            this.mHorseManager.spaceReleaseEvent();
         }
      }
   }
   function resetCameraRate()
   {
      this.mVirtualCamera.setMoveRate(0.25);
   }
   function backToStartButtonPressed()
   {
      if(!this.mPaused)
      {
         this.pauseGame();
         this.mHud.fadeOut();
         this.mVirtualCamera.setMoveRate(1);
         this.mTimer.setTimer(0.5,Delegate.create(this,this.resetPlayer));
      }
   }
   function moveToLocationEntranceEvent(e)
   {
      this.mHorseManager.movePlayerToPosition(e.position,e.mapElement);
   }
   function locationEntranceRollOverEvent(e)
   {
      this.mHud.setPointer("entrance");
   }
   function playerReachedLocationEvent(e)
   {
      this.exitMap(e.position,e.scene);
   }
   function lock(lockNow)
   {
      if(lockNow == undefined)
      {
         lockNow = true;
      }
      this.mLock = lockNow;
      if(lockNow)
      {
         this.mHud.setPointer("busy");
      }
      else
      {
         this.setDefaultCursor();
      }
   }
   function timesUpEvent(event)
   {
      this.mBaseScope.popup("West/promo/lose.swf");
   }
   function cowCorralledEvent(event)
   {
      this.mTotalCowsCorralled = this.mTotalCowsCorralled + 1;
      this.mHudContainer.hudClip.totalCows.text = this.mTotalCowsCorralled + "/" + this.MIN_COWS_TO_CORRAL;
      if(this.mTotalCowsCorralled >= this.MIN_COWS_TO_CORRAL && this.mWinTimer == null)
      {
         this.mHud.stopTimer(true);
         this.mWinTimer = _global.setTimeout(Delegate.create(this,this.doWin),2000);
      }
   }
   function doWin()
   {
      this.mBaseScope.popup("West/promo/win.swf");
   }
}
