class boat.BoatScene extends GameScene
{
   var BACKGROUND_ASSET = "background";
   var TERRAIN = "terrain";
   var WATER = "water";
   var FOG_ASSET = "fog";
   var LIGHTHOUSE_X = 157;
   var LIGHTHOUSE_Y = 1046;
   var _lightMode = false;
   var _lightAimed = false;
   static var EXTERNAL_ASSET_PREFIX = "scenes/islandGhost/TopDownScenes/";
   var LOCKET_ITEM = 387;
   var MEDAL_ITEM = 1023;
   var SCRAPBOOK_ITEM = 389;
   function BoatScene(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function init2() /*: 10 */
   {
      if(super.__get__lso().data.ghost_inLightHouse)
      {
         this._lightMode = true;
         super.__get__lso().data.ghost_inLightHouse = false;
         super.__get__lso().flush();
      }
      var _loc6_ = false;
      if(super.__get__avatar().checkItem(this.MEDAL_ITEM, "Ghost"))
      {
         _loc6_ = true;
      }
      this.SCENE_WIDTH = 1500;
      this.SCENE_HEIGHT = 1260;
      super.init2();
      var _loc5_ = super.__get__container().attachMovie(this.WATER, "waterVector", super.__get__container().getNextHighestDepth());
      this._water = super.__get__container().createEmptyMovieClip("water", super.__get__container().getNextHighestDepth());
      utils.ImageUtils.convertToTiledBitmap(_loc5_, this._water);
      _loc5_.removeMovieClip();
      _loc5_ = null;
      super.__get__sceneContainer().swapDepths(this._water);
      this._waves = super.__get__sceneContainer().createEmptyMovieClip("waves", super.__get__sceneContainer().getNextHighestDepth());
      this._backgroundVector = super.__get__sceneContainer().attachMovie(this.BACKGROUND_ASSET, "bgVector", super.__get__sceneContainer().getNextHighestDepth());
      this._backgroundContainer = super.__get__sceneContainer().createEmptyMovieClip("background", super.__get__sceneContainer().getNextHighestDepth());
      utils.ImageUtils.convertToTiledBitmap(this._backgroundVector, this._backgroundContainer, this.SCENE_WIDTH, this.SCENE_HEIGHT);
      this._terrainContainer = super.__get__sceneContainer().attachMovie(this.TERRAIN, "terrain", super.__get__sceneContainer().getNextHighestDepth());
      this._terrainContainer._alpha = 0;
      this._locationContainer = super.__get__sceneContainer().createEmptyMovieClip("locations", super.__get__sceneContainer().getNextHighestDepth());
      this._playerContainer = super.__get__sceneContainer().createEmptyMovieClip("player", super.__get__sceneContainer().getNextHighestDepth());
      this._interactiveContainer = super.__get__sceneContainer().attachMovie("interactive", "interactive", super.__get__sceneContainer().getNextHighestDepth());
      this._interactiveContainer.shipwreck._visible = false;
      this._terrainContainer.shipwreck._xscale = this._terrainContainer.shipwreck._yscale = 1;
      this._locationManager = new LocationManager(this._locationContainer);
      this._locationManager.addEventListener("MoveToLocationEntrance", Delegate.create(this, this.moveToLocationEntranceEvent));
      this._locationManager.addEventListener("LocationEntranceRollOver", Delegate.create(this, this.locationEntranceRollOverEvent));
      if(!this._lightMode)
      {
         this._locationManager.createLocation(this._terrainContainer.lighthouse, {name: "LighthouseExterior", x: 979, y: 2033}, 130);
         this._locationManager.createLocation(this._terrainContainer.home, {name: "GhostDwellings", x: 3321, y: 1966}, 0);
      }
      this._hudContainer = super.__get__container().createEmptyMovieClip("hudContainer", this._container.getNextHighestDepth());
      var _loc4_ = this._hudContainer.attachMovie("hudClip", "hudClip", this._hudContainer.getNextHighestDepth());
      this._hud = new Hud(this._base, this._hudContainer, _loc4_, this);
      this._hud.initPointer(this._base.pointer);
      this._boatManager = new boat.BoatManager(this._playerContainer, super.__get__sceneContainer());
      if(this._lightMode)
      {
         this.createLight();
         _loc4_.exitButton.onRollOver = super.__get__base().useArrow;
         _loc4_.exitButton.onPress = Delegate.create(this, this.exitMap, null, {name: "LighthouseExterior", x: 1909, y: 722});
      }
      else
      {
         _loc4_.exitButton._visible = false;
         _loc4_.exitButtonText._visible = false;
         this.createPlayer();
      }
      this._locationManager.createLocation(this._terrainContainer.prison, {name: "GhostPrisonExterior", x: 577, y: 1018}, -75);
      if(super.__get__avatar().checkEvent("ghost_shipWreckOpen", "Ghost") && !super.__get__avatar().checkItem(this.LOCKET_ITEM, "Ghost") && !super.__get__avatar().checkItem(this.SCRAPBOOK_ITEM, "Ghost"))
      {
         this._interactiveContainer.shipwreck._visible = true;
         this._terrainContainer.shipwreck._xscale = this._terrainContainer.shipwreck._yscale = 100;
         this._locationManager.createLocation(this._terrainContainer.shipwreck, {name: "Shipwreck"});
         if(!this._lightMode && !_loc6_)
         {
            this.aimLightHouse(this._interactiveContainer.shipwreck._x, this._interactiveContainer.shipwreck._y);
         }
      }
      this.setupInput();
      this.createWaves();
      this.start();
      utils.Logger.log("BoatMap created : " + arguments, utils.Logger.ALL);
   }
   function aimLightHouse(x, y) /*: 4 3 2 */
   {
      if(!this._lightAimed)
      {
         this._light = new boat.entity.LightBeam(this._playerContainer, this.LIGHTHOUSE_X, this.LIGHTHOUSE_Y, "lightbeam");
         this._lighthouseGlow = new MouseRotate(this._interactiveContainer, this._interactiveContainer.glow);
      }
      this._light.__get__target().x = x;
      this._light.__get__target().y = y;
      this._light.snapToTarget();
      this._lighthouseGlow.setRotationTargetPosition(new flash.geom.Point(x, y));
      this._lighthouseGlow.updateToTargetRotation();
      this._lightAimed = true;
   }
   function createLight()
   {
      this._light = this._boatManager.createLight(157, 1046);
      this._camera.setTarget(this._light.__get__clip());
      this._lighthouseGlow = new MouseRotate(this._interactiveContainer, this._interactiveContainer.glow);
      this._lighthouseGlow.setRotationTarget(this._light.__get__clip());
   }
   function createPlayer()
   {
      var _loc3_ = this._boatManager.create(super.__get__lso().data.ghost_boatSceneX, super.__get__lso().data.ghost_boatSceneY, super.__get__lso().data.ghost_boatSceneRotation);
      this._boatManager.addEventListener("PlayerReachedLocation", Delegate.create(this, this.playerReachedLocationEvent));
      <boat.entity.Boat>(_loc3_).__set__waves(this._waves);
      this._camera.setTarget(_loc3_.__get__clip());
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
      this._water.onPress = Delegate.create(this, this.pressEvent);
      this._water.onMouseUp = Delegate.create(this, this.releaseEvent);
      this._water.onRollOver = Delegate.create(this, this.setDefaultCursor);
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
         this._boatManager.update();
         this._boatManager.checkTerrainHits(this._terrainContainer);
         if(this._lightMode)
         {
            this._lighthouseGlow.updateToTargetRotation();
         }
         else if(!this._lightAimed)
         {
            this._interactiveContainer.glow._rotation += 2;
         }
      }
   }
   function pressEvent()
   {
      if(!super.__get__pausedGame())
      {
         this._boatManager.pressEvent();
      }
   }
   function releaseEvent()
   {
      if(!super.__get__pausedGame())
      {
         this._boatManager.releaseEvent();
      }
   }
   function moveToLocationEntranceEvent(e)
   {
      var _loc2_ = e.entity;
      var _loc3_ = _loc2_.getScene();
      if(this._lightMode)
      {
         switch(_loc3_.name)
         {
            case "Shipwreck":
               this._hud.showSpeechBubble("Even with this light I can't make out what's there.");
               break;
            case "GhostDwellings":
               this._hud.showSpeechBubble("That is the town.");
               break;
            case "LighthouseExterior":
               this._hud.showSpeechBubble("This is the lighthouse.");
               break;
            case "GhostPrisonExterior":
               this._hud.showSpeechBubble("It looks like there is a building out there.  I should check it out!");
               break;
         }
      }
      else
      {
         this._boatManager.movePlayerToPosition(e.position, _loc2_);
      }
   }
   function locationEntranceRollOverEvent(e)
   {
      var _loc2_ = e.entity;
      if(_loc2_.getScene().name == "Shipwreck" || this._lightMode)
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
      var _loc4_ = e.entity;
      if(_loc4_.getScene().name == "Shipwreck")
      {
         if(!super.__get__avatar().checkItem(this.LOCKET_ITEM, "Ghost"))
         {
            this._hud.showSpeechBubble("There is something in the wreckage!", undefined, new flash.geom.Point(120, 320));
            _global.setTimeout(Delegate.create(this, this.giveLocket), 3500);
         }
      }
      else
      {
         super.__get__lso().data.ghost_boatSceneX = _loc4_.x;
         super.__get__lso().data.ghost_boatSceneY = _loc4_.y;
         super.__get__lso().data.ghost_boatSceneRotation = _loc4_.rotation;
         super.__get__lso().flush();
         this.exitMap(e.position, _loc4_.getScene());
      }
   }
   function giveLocket()
   {
      super.getItem(this.LOCKET_ITEM, "Ghost");
   }
   function createWaves()
   {
      for(var _loc2_ = 1; _loc2_ <= 10; _loc2_++)
      {
         this.createWave();
      }
   }
   function createWave()
   {
      var _loc6_ = this._waves.getNextHighestDepth();
      var _loc3_ = this._waves.attachMovie("Wave", "wave" + _loc6_, _loc6_);
      var _loc5_ = Math.random() * this.VIEW_WIDTH;
      var _loc4_ = Math.random() * this.VIEW_HEIGHT;
      _loc3_._x = _loc5_ - super.__get__sceneContainer()._x;
      _loc3_._y = _loc4_ - super.__get__sceneContainer()._y;
      _loc3_.initX = _loc5_;
      _loc3_.initY = _loc4_;
      _loc3_._rotation = 45 + Math.random() * 10 - 5;
      _loc3_.baseScale = _loc3_._xscale = _loc3_._yscale = Math.random() * 50 + 100;
      if(Math.random() < 0.5)
      {
         _loc3_._xscale *= -1;
      }
      _loc3_.t = Math.random() * 6;
      _loc3_.onEnterFrame = Delegate.create(this, this.moveWave, _loc3_);
   }
   function moveWave(clip)
   {
      clip.t += 0.05;
      clip._yscale = clip.baseScale / 2 + Math.sin(clip.t) * 50;
      clip._alpha = 50 + 50 * Math.sin(clip.t);
      if(clip._alpha == 0)
      {
         clip._x = clip.initX - super.__get__sceneContainer()._x;
         clip._y = clip.initY - super.__get__sceneContainer()._y;
      }
   }
}
