class motorcycle.MotorcycleMap extends shared.Map
{
   var GRID_HEIGHT;
   var GRID_WIDTH;
   var MAP_HEIGHT;
   var MAP_WIDTH;
   var dispatchEvent;
   var mBackgroundContainer;
   var mForegroundContainer;
   var mHud;
   var mHudContainer;
   var mLocationContainer;
   var mLocationManager;
   var mMapContainer;
   var mMapGrid;
   var mMotorcycleManager;
   var mPaused;
   var mPlayerContainer;
   var mTerrainLayer;
   var mTimer;
   var mVirtualCamera;
   var makeBitmap;
   var pauseGame;
   var setUICursor;
   var BACKGROUND_ASSET = "background";
   var FOREGROUND_ASSET = "foreground";
   var TERRAIN_ASSET = "collision";
   function MotorcycleMap(baseScope, scope, playerPositionX, playerPositionY)
   {
      super(baseScope,scope,this.mMapGrid);
      mx.events.EventDispatcher.initialize(this);
      this.MAP_WIDTH = 4000;
      this.MAP_HEIGHT = 4500;
      this.GRID_WIDTH = 40;
      this.GRID_HEIGHT = 45;
      this.mMapGrid.createMap(this.MAP_WIDTH,this.MAP_HEIGHT,this.GRID_WIDTH,this.GRID_HEIGHT);
      this.mVirtualCamera = new shared.VirtualCamera(this.mMapContainer,shared.Map.STAGE_WIDTH,shared.Map.STAGE_HEIGHT,0,0,this.MAP_WIDTH,this.MAP_HEIGHT);
      var _loc6_ = this.mMapContainer.attachMovie(this.BACKGROUND_ASSET,"background",this.mMapContainer.getNextHighestDepth());
      this.makeBitmap(_loc6_,this.mBackgroundContainer,_loc6_._width,_loc6_._height,true,16777215);
      this.mLocationContainer = this.mMapContainer.createEmptyMovieClip("locations",this.mMapContainer.getNextHighestDepth());
      this.mPlayerContainer = this.mMapContainer.createEmptyMovieClip("player",this.mMapContainer.getNextHighestDepth());
      var _loc5_ = this.mMapContainer.attachMovie(this.FOREGROUND_ASSET,"foreground",this.mMapContainer.getNextHighestDepth());
      this.mForegroundContainer = this.mMapContainer.createEmptyMovieClip("backgroundContainer",this.mMapContainer.getNextHighestDepth());
      this.makeBitmap(_loc5_,this.mForegroundContainer,_loc5_._width,_loc5_._height,true,16777215);
      this.mTerrainLayer = this.mMapContainer.attachMovie(this.TERRAIN_ASSET,"collision",this.mMapContainer.getNextHighestDepth());
      this.mTerrainLayer._alpha = 0;
      this.mLocationManager = new shared.LocationManager(this.mLocationContainer,this.mMapGrid);
      this.mLocationManager.addEventListener("MoveToLocationEntrance",Delegate.create(this,this.moveToLocationEntranceEvent));
      this.mLocationManager.addEventListener("LocationEntranceRollOver",Delegate.create(this,this.locationEntranceRollOverEvent));
      this.mLocationManager.createLocation(new flash.geom.Point(0,4200),"genericLocation",100,100,{name:"Turnpike",x:2640,y:1150},true);
      this.createPlayer(playerPositionX,playerPositionY);
      var _loc4_ = this.mHud.getClip();
      this.mHud.fadeIn();
      _loc4_.lookAroundButton.onRelease = Delegate.create(this,this.lookAroundButtonPressed);
      _loc4_.backToStartButton.onRelease = Delegate.create(this,this.backToStartButtonPressed);
      _loc4_.lookAroundButton.onRollOver = Delegate.create(super,this.setUICursor);
      _loc4_.backToStartButton.onRollOver = Delegate.create(super,this.setUICursor);
      utils.Logger.log("MotorcycleMap created : " + arguments,utils.Logger.ALL);
   }
   function showDirections(showNow)
   {
      trace("MotorcycleMap :: showDirections : " + showNow);
      if(showNow)
      {
         this.mHud.setMiniMap(this.mHudContainer.hudClip.miniMap);
         this.mHud.setMiniMapButton(this.mHudContainer.hudClip.mapButton);
      }
      else
      {
         this.mHudContainer.hudClip.miniMap._visible = false;
         this.mHudContainer.hudClip.mapButton._visible = false;
      }
   }
   function createPlayer(playerPositionX, playerPositionY)
   {
      this.mMotorcycleManager = new motorcycle.MotorcycleManager(this.mMapContainer,this.mPlayerContainer,playerPositionX,playerPositionY);
      this.mMotorcycleManager.addEventListener("PlayerReachedLocation",Delegate.create(this,this.playerReachedLocationEvent));
      var _loc2_ = this.mMotorcycleManager.getPlayer();
      this.mVirtualCamera.setTarget(this.mMapContainer,_loc2_.getClip());
   }
   function resetPlayer()
   {
      this.pauseGame(false);
      this.mMotorcycleManager.resetPlayerPosition();
      this.mHud.fadeIn();
      this.mTimer.setTimer(0.5,Delegate.create(this,this.resetCameraRate));
   }
   function resetCameraRate()
   {
      this.mVirtualCamera.setMoveRate(0.25);
   }
   function start()
   {
      super.start();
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
         this.mMotorcycleManager.checkTerrainHits(this.mTerrainLayer.wall);
         this.mMotorcycleManager.checkWaterHits(this.mTerrainLayer.water);
         this.mMotorcycleManager.update();
      }
   }
   function mapPressEvent()
   {
      if(!this.mPaused)
      {
         this.mMotorcycleManager.mousePressEvent();
      }
   }
   function mapReleaseEvent()
   {
      if(!this.mPaused)
      {
         this.mMotorcycleManager.mouseReleaseEvent();
      }
   }
   function keyPressEvent()
   {
      if(!this.mPaused)
      {
         if(Key.getCode() == 32)
         {
            this.mMotorcycleManager.spacePressEvent();
         }
      }
   }
   function keyReleaseEvent()
   {
      if(!this.mPaused)
      {
         if(Key.getCode() == 32)
         {
            this.mMotorcycleManager.spaceReleaseEvent();
         }
      }
   }
   function moveToLocationEntranceEvent(e)
   {
      var _loc2_ = shared.mapElement.Location(e.mapElement).getScene();
      this.exitMap(motorcycle.mapElement.Motorcycle(this.mMotorcycleManager.getPlayer()).getPosition(),_loc2_);
   }
   function locationEntranceRollOverEvent(e)
   {
      this.mHud.setPointer("exit");
   }
   function playerReachedLocationEvent(e)
   {
      this.exitMap(e.position,e.scene);
   }
   function lookAroundButtonPressed()
   {
      var _loc2_;
      if(!this.mPaused)
      {
         this.pauseGame();
         _loc2_ = this.mMotorcycleManager.getPlayer();
         if(this.mMotorcycleManager.checkGoalHits(this.mTerrainLayer.goal))
         {
            this.exitMap(_loc2_.getPosition(),{name:"GatedForest",x:1770,y:730});
         }
         else
         {
            this.exitMap(_loc2_.getPosition(),{name:"RandomForest",x:935,y:730,water:this.mMotorcycleManager.checkWaterHits(this.mTerrainLayer.water)});
         }
      }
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
}
