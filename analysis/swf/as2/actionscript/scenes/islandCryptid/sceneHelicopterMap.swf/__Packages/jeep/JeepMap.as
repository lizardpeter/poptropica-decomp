class jeep.JeepMap extends shared.Map
{
   var dispatchEvent;
   var mBackgroundContainer;
   var mFenceClips;
   var mFenceContainer;
   var mFlockContainer;
   var mFlockManager;
   var mForegroundContainer;
   var mHud;
   var mHudContainer;
   var mJeepManager;
   var mLocationContainer;
   var mLocationManager;
   var mMapContainer;
   var mMapGrid;
   var mPlayerContainer;
   var mTerrainLayer;
   var mTimer;
   var mVirtualCamera;
   var BACKGROUND_ASSET = "background";
   var FOREGROUND_ASSET = "foreground";
   var TERRAIN_ASSET = "collision";
   var mWrongGoatMessage = false;
   function JeepMap(baseScope, scope, playerPositionX, playerPositionY)
   {
      super(baseScope,scope,this.mMapGrid);
      mx.events.EventDispatcher.initialize(this);
      this.MAP_WIDTH = 5500;
      this.MAP_HEIGHT = 7000;
      this.GRID_WIDTH = 55;
      this.GRID_HEIGHT = 70;
      this.mMapGrid.createMap(this.MAP_WIDTH,this.MAP_HEIGHT,this.GRID_WIDTH,this.GRID_HEIGHT);
      this.mVirtualCamera = new shared.VirtualCamera(this.mMapContainer,shared.Map.STAGE_WIDTH,shared.Map.STAGE_HEIGHT,0,0,this.MAP_WIDTH,this.MAP_HEIGHT);
      var _loc5_ = this.mMapContainer.attachMovie(this.BACKGROUND_ASSET,"background",this.mMapContainer.getNextHighestDepth());
      this.makeBitmap(_loc5_,this.mBackgroundContainer,_loc5_._width,_loc5_._height,true,16777215);
      this.mLocationContainer = this.mMapContainer.createEmptyMovieClip("locations",this.mMapContainer.getNextHighestDepth());
      this.mFlockContainer = this.mMapContainer.createEmptyMovieClip("flock",this.mMapContainer.getNextHighestDepth());
      this.mFenceContainer = this.mMapContainer.attachMovie("fences","fences",this.mMapContainer.getNextHighestDepth());
      this.mPlayerContainer = this.mMapContainer.createEmptyMovieClip("player",this.mMapContainer.getNextHighestDepth());
      var _loc4_ = this.mMapContainer.attachMovie(this.FOREGROUND_ASSET,"foreground",this.mMapContainer.getNextHighestDepth());
      this.mForegroundContainer = this.mMapContainer.createEmptyMovieClip("backgroundContainer",this.mMapContainer.getNextHighestDepth());
      this.makeBitmap(_loc4_,this.mForegroundContainer,_loc4_._width,_loc4_._height,true,16777215);
      this.mTerrainLayer = this.mMapContainer.attachMovie(this.TERRAIN_ASSET,"collision",this.mMapContainer.getNextHighestDepth());
      this.mTerrainLayer._alpha = 0;
      this.mLocationManager = new shared.LocationManager(this.mLocationContainer,this.mMapGrid);
      this.mLocationManager.addEventListener("MoveToLocationEntrance",Delegate.create(this,this.moveToLocationEntranceEvent));
      this.mLocationManager.addEventListener("LocationEntranceRollOver",Delegate.create(this,this.locationEntranceRollOverEvent));
      this.mLocationManager.createLocation(new flash.geom.Point(900,995),"boltCutterFarm",100,100,{name:"PRBoltCutterFarm",x:341,y:2595},true);
      this.mLocationManager.createLocation(new flash.geom.Point(5239,1837),"brotherFarm",100,100,{name:"PRBrotherFarm",x:2754,y:1456},true);
      this.mLocationManager.createLocation(new flash.geom.Point(766,3597),"spottedGoatFarm",100,100,{name:"PRSpottedGoatFarm",x:2214,y:2134},true);
      this.mLocationManager.createLocation(new flash.geom.Point(4980,6400),"dustyFarm",100,100,{name:"PRDustyFarm",x:1551,y:1114},true);
      this.mLocationManager.createLocation(new flash.geom.Point(2913,2008),"outcrop",100,100,{name:"PROutcrop",x:896,y:1214},true);
      this.mFlockManager = new jeep.FlockManager(this.mFlockContainer,this.mMapGrid);
      this.mFlockManager.addEventListener("MinimumElementsInPosition",Delegate.create(this,this.goatsInPositionEvent));
      this.mFlockManager.addEventListener("WrongElementInPosition",Delegate.create(this,this.wrongGoatInPositionEvent));
      this.mFlockManager.addEventListener("ElementInPosition",Delegate.create(this,this.goatInPositionEvent));
      this.mFlockManager.createFlock(new flash.geom.Point(1500,1500),8,2,["whiteGoat","brownGoat"],"spottedGoat",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(1500,3500),5,2,["whiteGoat","brownGoat"],"spottedGoat",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(2000,2000),7,2,["whiteGoat","brownGoat"],"spottedGoat",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(3500,2500),6,2,["whiteGoat","brownGoat"],"spottedGoat",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(1800,4200),8,2,["whiteGoat","brownGoat"],"spottedGoat",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(3300,5900),7,2,["whiteGoat","brownGoat"],"spottedGoat",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(4200,6100),6,2,["whiteGoat","brownGoat"],"spottedGoat",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(4600,2800),6,2,["whiteGoat","brownGoat"],"spottedGoat",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(4200,1800),10,2,["whiteGoat","brownGoat"],"spottedGoat",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(2500,2200),5,3,["whiteGoat","brownGoat"],"spottedGoat",300,300);
      this.createPlayer(playerPositionX,playerPositionY);
      var _loc6_ = this.mJeepManager.getPlayer();
      this.mFlockManager.setAvoidTarget(_loc6_.getClip());
      this.mHud.setMiniMap(this.mHudContainer.hudClip.miniMap);
      this.mHud.setMiniMapButton(this.mHudContainer.hudClip.mapButton);
      this.mHud.fadeIn();
      this.mHudContainer.hudClip.backToStartButton.onRelease = Delegate.create(this,this.backToStartButtonPressed);
      this.mHudContainer.hudClip.backToStartButton.onRollOver = Delegate.create(super,this.setUICursor);
      this.mFenceClips = utils.SceneUtils.getElementsInContainer(this.mFenceContainer,"fence","movieclip");
      utils.Logger.log("JeepMap created : " + arguments,utils.Logger.ALL);
   }
   function createPlayer(playerPositionX, playerPositionY)
   {
      this.mJeepManager = new jeep.JeepManager(this.mMapContainer,this.mPlayerContainer,playerPositionX,playerPositionY);
      this.mJeepManager.addEventListener("PlayerReachedLocation",Delegate.create(this,this.playerReachedLocationEvent));
      var _loc2_ = this.mJeepManager.getPlayer();
      this.mVirtualCamera.setTarget(this.mMapContainer,_loc2_.getClip());
   }
   function start()
   {
      super.start();
   }
   function showOutCrop()
   {
      this.mHudContainer.hudClip.miniMap.outcropStar._visible = true;
      this.mLocationManager.createLocation(new flash.geom.Point(2913,2008),"outcrop",100,100,{name:"PROutcrop",x:896,y:1214},true);
   }
   function showGoats()
   {
      this.mFlockManager.setHerding(false);
      this.mFlockManager.createFlock(new flash.geom.Point(2800,2050),3,3,["whiteGoat","brownGoat"],"spottedGoat",75,75,true);
   }
   function exitMap(position, scene)
   {
      this.dispatchEvent({type:"ExitMap",position:position,scene:scene});
   }
   function resetPlayer()
   {
      this.pauseGame(false);
      this.mJeepManager.resetPlayerPosition();
      this.mHud.fadeIn();
      this.mTimer.setTimer(0.5,Delegate.create(this,this.resetCameraRate));
   }
   function restorePlayer()
   {
      this.pauseGame(false);
      this.mJeepManager.restorePlayerPosition();
      this.mHud.fadeIn();
      this.mTimer.setTimer(0.5,Delegate.create(this,this.resetCameraRate));
   }
   function update()
   {
      if(!this.mPaused)
      {
         super.update();
         this.mJeepManager.checkTerrainHits(this.mTerrainLayer.wall);
         this.mJeepManager.checkBumpHits(this.mTerrainLayer.bumps);
         this.mJeepManager.checkWaterHits(this.mTerrainLayer.water);
         this.mJeepManager.checkFenceHits(this.mBackgroundContainer,this.mFenceClips);
         this.mJeepManager.update();
         this.mFlockManager.update();
         this.mHud.updatePlayerMapPosition(shared.MapGrid.convertToGridPosition(this.mJeepManager.getPlayerPosition()));
      }
   }
   function mapPressEvent()
   {
      if(!this.mPaused)
      {
         this.mJeepManager.mousePressEvent();
      }
   }
   function mapReleaseEvent()
   {
      if(!this.mPaused)
      {
         this.mJeepManager.mouseReleaseEvent();
      }
   }
   function keyPressEvent()
   {
      if(!this.mPaused)
      {
         if(Key.getCode() == 32)
         {
            this.mJeepManager.spacePressEvent();
         }
      }
   }
   function keyReleaseEvent()
   {
      if(!this.mPaused)
      {
         if(Key.getCode() == 32)
         {
            this.mJeepManager.spaceReleaseEvent();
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
      this.mJeepManager.movePlayerToPosition(e.position,e.mapElement);
   }
   function locationEntranceRollOverEvent(e)
   {
      this.mHud.setPointer("elementName","EXIT JEEP");
   }
   function playerReachedLocationEvent(e)
   {
      this.exitMap(e.position,e.scene);
   }
   function goatsInPositionEvent(e)
   {
      this.dispatchEvent({type:"GoatsInPosition"});
      this.mHud.showSpeechBubble("There, that\'s the last one!");
   }
   function wrongGoatInPositionEvent(e)
   {
      if(!this.mWrongGoatMessage)
      {
         if(flash.geom.Point.distance(this.mJeepManager.getPlayerPosition(),new flash.geom.Point(2900,2000)) < 300)
         {
            this.mWrongGoatMessage = true;
            this.mHud.showSpeechBubble("Only spotted goats will lure the Chupacabra.");
         }
      }
   }
   function goatInPositionEvent(e)
   {
      if(e.total == 1)
      {
         this.mHud.showSpeechBubble("I can herd goats in here to lure the Chupacabra.  Just need " + (e.minimum - e.total) + " more.");
      }
      else
      {
         this.mHud.showSpeechBubble("That\'s " + e.total + " spotted goats.  Only " + (e.minimum - e.total) + " more!");
      }
   }
}
