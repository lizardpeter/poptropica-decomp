class RoverScene extends GameScene
{
   var _detectorWait = 0;
   var _detectorActive = false;
   var BACKGROUND_ASSET = "background";
   var FOREGROUND_ASSET = "foreground";
   var COLLISION = "collision";
   static var EXTERNAL_ASSET_PREFIX = "scenes/islandMoon/assets/";
   function RoverScene(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function init2() /*: 20 */
   {
      var _loc3_ = false;
      var _loc9_ = false;
      if(super.__get__avatar().checkEvent("moon_obeliskActivated", "Moon"))
      {
         _loc3_ = true;
      }
      if(super.__get__avatar().checkEvent("moon_alienBaseOpened", "Moon"))
      {
         _loc9_ = true;
      }
      if(super.__get__avatar().checkEvent("moon_gotGeiger", "Moon"))
      {
         this._detectorActive = true;
      }
      this.SCENE_WIDTH = 5400;
      this.SCENE_HEIGHT = 5200;
      super.init2();
      var _loc4_ = super.__get__sceneContainer().attachMovie(this.BACKGROUND_ASSET, "bgVector", super.__get__sceneContainer().getNextHighestDepth());
      this._backgroundContainer = super.__get__sceneContainer().createEmptyMovieClip("background", super.__get__sceneContainer().getNextHighestDepth());
      _loc4_.alienBaseEntrance._visible = _loc9_;
      if(_loc3_)
      {
         _loc4_.obelisk1Art.gotoAndStop(3);
      }
      else if(this._detectorActive)
      {
         _loc4_.obelisk1Art.gotoAndStop(2);
      }
      utils.ImageUtils.convertToTiledBitmap(_loc4_, this._backgroundContainer, this.SCENE_WIDTH, this.SCENE_HEIGHT);
      this._locationContainer = super.__get__sceneContainer().createEmptyMovieClip("locations", super.__get__sceneContainer().getNextHighestDepth());
      this._fxBackgroundContainer = super.__get__sceneContainer().createEmptyMovieClip("fxBackground", super.__get__sceneContainer().getNextHighestDepth());
      this._playerContainer = super.__get__sceneContainer().createEmptyMovieClip("player", super.__get__sceneContainer().getNextHighestDepth());
      this._fxContainer = super.__get__sceneContainer().createEmptyMovieClip("fx", super.__get__sceneContainer().getNextHighestDepth());
      var _loc8_ = super.__get__sceneContainer().attachMovie(this.FOREGROUND_ASSET, "foreground", super.__get__sceneContainer().getNextHighestDepth());
      this._foregroundContainer = super.__get__sceneContainer().createEmptyMovieClip("foregroundContainer", super.__get__sceneContainer().getNextHighestDepth());
      _loc8_.obeliskLights._visible = _loc3_;
      utils.ImageUtils.convertToTiledBitmap(_loc8_, this._foregroundContainer, this.SCENE_WIDTH, this.SCENE_HEIGHT);
      this._collisionContainer = super.__get__sceneContainer().attachMovie(this.COLLISION, this.COLLISION, super.__get__sceneContainer().getNextHighestDepth());
      if(_loc3_)
      {
         this._collisionContainer.wall.attachMovie("obeliskHit", "obeliskHit", this._collisionContainer.wall.getNextHighestDepth(), {_x: 544, _y: 1719});
      }
      this._collisionContainer._alpha = 0;
      this._locationManager = new LocationManager(this._locationContainer);
      this._locationManager.addEventListener("MoveToLocationEntrance", Delegate.create(this, this.moveToLocationEntranceEvent));
      this._locationManager.addEventListener("LocationEntranceRollOver", Delegate.create(this, this.locationEntranceRollOverEvent));
      this._locationManager.createLocation(this._collisionContainer.locations.vehicleBay, {name: "VehicleBay", x: 110, y: 1357}, -90);
      this._locationManager.createLocation(this._collisionContainer.locations.rockLab1, {name: "RockLab", x: 82, y: 752}, -90);
      this._locationManager.createLocation(this._collisionContainer.locations.researchLab, {name: "ResearchLab", x: 3114, y: 1722}, -90);
      this._locationManager.createLocation(this._collisionContainer.locations.biodome, {name: "BioDome", x: 142, y: 1597}, -90);
      if(this._detectorActive)
      {
         this._locationManager.createLocation(this._collisionContainer.locations.obelisk1, {name: "Obelisk", x: 1137, y: 924}, -90);
      }
      this._locationManager.createLocation(this._collisionContainer.locations.obelisk2, {name: "Obelisk02", x: 1137, y: 924}, -90);
      this._locationManager.createLocation(this._collisionContainer.locations.obelisk3, {name: "Obelisk03", x: 1137, y: 924}, -90);
      this._locationManager.createLocation(this._collisionContainer.locations.obelisk4, {name: "Obelisk04", x: 1137, y: 924}, -90);
      if(_loc3_)
      {
         this._locationManager.createLocation(this._collisionContainer.locations.alienBase, {name: "AlienEntrance", x: 1356, y: 682}, -90);
      }
      this._hudContainer = super.__get__container().createEmptyMovieClip("hudContainer", this._container.getNextHighestDepth());
      var _loc11_ = this._hudContainer.attachMovie("hudClip", "hudClip", this._hudContainer.getNextHighestDepth());
      this._hud = new Hud(this._base, this._hudContainer, _loc11_, this);
      this._hud.addEventListener("PopupClosed", Delegate.create(this, this.unPauseGame));
      this._hud.addEventListener("PopupOpened", Delegate.create(this, this.pauseGame));
      this._hud.initPointer(this._base.pointer);
      this._hud.fadeIn();
      if(this._detectorActive)
      {
         this._hud.loadDetector();
      }
      this._roverManager = new RoverManager(this._playerContainer, super.__get__sceneContainer());
      this._roverCreator = new RoverCreator(this._playerContainer);
      this._roverCreator.fxContainer = this._fxContainer;
      this._roverCreator.fxBackgroundContainer = this._fxBackgroundContainer;
      this.createPlayer();
      this.setupInput();
      if(super.__get__avatar().checkEvent("moon_salernoEscaped", "Moon") && !super.__get__avatar().checkEvent("moon_salernoChased", "Moon"))
      {
         _loc5_ = this._collisionContainer.locations.rockLab1;
         _loc6_ = this._collisionContainer.locations.waypoint;
         _loc7_ = this._collisionContainer.locations.salernoGoal;
         _loc13_ = new entity.MapEntity(_loc6_, _loc6_._x, _loc6_._y);
         _loc12_ = new entity.MapEntity(_loc5_, _loc5_._x, _loc5_._y);
         _loc10_ = new entity.MapEntity(_loc7_, _loc7_._x, _loc7_._y);
         this._salerno = this.createSalerno();
         _loc16_ = new RoverChase(this, this._roverManager, this._salerno, _loc13_, _loc12_, _loc10_);
      }
      this.start();
      utils.Logger.log("sceneRover created.", utils.Logger.ALL);
   }
   function createSalerno()
   {
      var _loc5_ = super.__get__sceneContainer().createEmptyMovieClip("salerno", super.__get__sceneContainer().getNextHighestDepth());
      var _loc3_ = new RoverCreator(_loc5_);
      var _loc4_ = new RoverManager(_loc5_, super.__get__sceneContainer());
      _loc3_.fxContainer = this._fxContainer;
      _loc3_.fxBackgroundContainer = this._fxBackgroundContainer;
      _loc4_.add(_loc3_.create(642, 4240), false);
      return _loc4_;
   }
   function createPlayer()
   {
      var _loc3_ = this._roverCreator.create(super.__get__lso().data.RoverxPos, super.__get__lso().data.RoveryPos, super.__get__lso().data.moon_roverSceneRotation);
      this._roverManager.add(_loc3_, true);
      this._roverManager.addEventListener("PlayerReachedLocation", Delegate.create(this, this.playerReachedLocationEvent));
      this._camera.setTarget(_loc3_.__get__clip());
      this._hud.player = _loc3_;
   }
   function start()
   {
      super.start();
   }
   function exitMap(position, scene)
   {
      trace("debug exitMap : " + [scene.name, scene.x, scene.y]);
      super.__get__char().loadScene(scene.name, scene.x, scene.y);
   }
   function setupInput()
   {
      this._backgroundContainer.onPress = Delegate.create(this, this.pressEvent);
      this._backgroundContainer.onMouseUp = Delegate.create(this, this.releaseEvent);
      this._backgroundContainer.onRollOver = Delegate.create(this, this.setDefaultCursor);
   }
   function setDefaultCursor()
   {
      this._hud.setPointer("target");
   }
   function setUICursor()
   {
      this._hud.setPointer("click");
   }
   function update()
   {
      if(!super.__get__pausedGame())
      {
         super.update();
         this._roverManager.update();
         this._roverManager.checkTerrainHits(this._collisionContainer.wall);
         this._roverManager.checkBumpHits(this._collisionContainer.bumps);
         this._roverManager.checkHeightHits(this._collisionContainer.high, true);
         this._roverManager.checkHeightHits(this._collisionContainer.low, false);
         if(this._salerno != null)
         {
            this.updateSalerno();
         }
         if(this._detectorActive)
         {
            if(this._detectorWait < 1)
            {
               this._hud.updateMeterRange([this._collisionContainer.locations.obelisk1, this._collisionContainer.locations.obelisk2, this._collisionContainer.locations.obelisk3, this._collisionContainer.locations.obelisk4]);
               this._detectorWait = 5;
            }
            else
            {
               this._detectorWait--;
            }
         }
      }
   }
   function updateSalerno()
   {
      this._salerno.update();
      this._salerno.checkTerrainHits(this._collisionContainer.wall);
      this._salerno.checkBumpHits(this._collisionContainer.bumps);
      this._salerno.checkHeightHits(this._collisionContainer.high, true);
      this._salerno.checkHeightHits(this._collisionContainer.low, false);
   }
   function pressEvent()
   {
      if(!super.__get__pausedGame())
      {
         this._roverManager.pressEvent();
      }
   }
   function releaseEvent()
   {
      if(!super.__get__pausedGame())
      {
         this._roverManager.releaseEvent();
      }
   }
   function moveToLocationEntranceEvent(e)
   {
      var _loc2_ = e.entity;
      var _loc4_ = _loc2_.getScene();
      this._roverManager.movePlayerToPosition(e.position, _loc2_);
   }
   function locationEntranceRollOverEvent(e)
   {
      var _loc2_ = e.entity;
      if(String(_loc2_.getScene().name).indexOf("Obelisk") != -1 || _loc2_.getScene().name == "AlienBase")
      {
         this._hud.setPointer("examine");
      }
      else
      {
         this._hud.setPointer("entrance");
      }
   }
   function playerReachedLocationEvent(e)
   {
      if(this._salerno != null)
      {
         return;
      }
      var _loc3_ = e.entity;
      super.__get__lso().data.moon_roverSceneRotation = _loc3_.rotation;
      super.__get__lso().flush();
      this.exitMap(e.position, _loc3_.getScene());
   }
}
