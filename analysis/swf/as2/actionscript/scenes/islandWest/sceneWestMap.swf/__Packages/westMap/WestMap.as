class westMap.WestMap extends shared.Map
{
   var dispatchEvent;
   var mBackgroundContainer;
   var mBaseScope;
   var mFlockContainer;
   var mFlockManager;
   var mForegroundContainer;
   var mGangHorses;
   var mHorseManager;
   var mHud;
   var mHudContainer;
   var mLasso;
   var mLocationContainer;
   var mLocationManager;
   var mMapContainer;
   var mMapGrid;
   var mMidgroundContainer;
   var mPlayerContainer;
   var mPlayerDistanceFromCenter;
   var mTerrainLayer;
   var mTimer;
   var mVirtualCamera;
   var mWinTimer = null;
   var mLock = false;
   var mTotalCowsCorralled = 0;
   var mMustacioCaught = false;
   var MIN_COWS_TO_CORRAL = 5;
   var BACKGROUND_ASSET = "background";
   var MIDGROUND_ASSET = "midground";
   var FOREGROUND_ASSET = "foreground";
   var TERRAIN_ASSET = "collision";
   var GANG_GROUP_ID = 666;
   function WestMap(baseScope, scope, location)
   {
      super(baseScope,scope,this.mMapGrid);
      mx.events.EventDispatcher.initialize(this);
      this.mTimer = new FrameTimer();
      this.GRID_WIDTH = 59;
      this.GRID_HEIGHT = 70;
      this.MAP_WIDTH = this.GRID_WIDTH * 100;
      this.MAP_HEIGHT = this.GRID_HEIGHT * 100;
      this.mMapGrid.createMap(this.MAP_WIDTH,this.MAP_HEIGHT,this.GRID_WIDTH,this.GRID_HEIGHT);
      this.mVirtualCamera = new shared.VirtualCamera(this.mMapContainer,shared.Map.STAGE_WIDTH,shared.Map.STAGE_HEIGHT,0,0,this.MAP_WIDTH,this.MAP_HEIGHT);
      var _loc5_ = this.mMapContainer.attachMovie(this.BACKGROUND_ASSET,"background",this.mMapContainer.getNextHighestDepth());
      this.makeBitmap(_loc5_,this.mBackgroundContainer,_loc5_._width,_loc5_._height,true,16777215);
      this.mTerrainLayer = this.mMapContainer.attachMovie(this.TERRAIN_ASSET,"collision",this.mMapContainer.getNextHighestDepth());
      this.mLocationContainer = this.mTerrainLayer.locations;
      this.mLocationContainer.Gold._visible = false;
      this.mLocationContainer.Hideout._visible = false;
      this.mTerrainLayer.wall._visible = false;
      this.mTerrainLayer.water._visible = false;
      this.mTerrainLayer.fence._visible = false;
      this.mMidgroundContainer = this.mMapContainer.createEmptyMovieClip("midgroundContainer",this.mMapContainer.getNextHighestDepth());
      this.mFlockContainer = this.mMapContainer.createEmptyMovieClip("flock",this.mMapContainer.getNextHighestDepth());
      this.mPlayerContainer = this.mMapContainer.createEmptyMovieClip("player",this.mMapContainer.getNextHighestDepth());
      var _loc4_ = this.mMapContainer.attachMovie(this.FOREGROUND_ASSET,"foreground",this.mMapContainer.getNextHighestDepth());
      this.mForegroundContainer = this.mMapContainer.createEmptyMovieClip("foregroundContainer",this.mMapContainer.getNextHighestDepth());
      this.makeBitmap(_loc4_,this.mForegroundContainer,_loc4_._width,_loc4_._height,true,16777215);
      this.mLocationManager = new shared.LocationManager(this.mLocationContainer,this.mMapGrid);
      this.mLocationManager.addEventListener("MoveToLocationEntrance",Delegate.create(this,this.moveToLocationEntranceEvent));
      this.mLocationManager.addEventListener("LocationEntranceRollOver",Delegate.create(this,this.locationEntranceRollOverEvent));
      this.mLocationManager.createLocation(this.mLocationContainer.WestMain1,{name:"WestMain",x:50,y:1238},180);
      this.mLocationManager.createLocation(this.mLocationContainer.WestMain2,{name:"WestMain",x:6536,y:1238},90);
      this.mLocationManager.createLocation(this.mLocationContainer.DiamondPlains1,{name:"DiamondPlains01",x:50,y:1630},-90);
      this.mLocationManager.createLocation(this.mLocationContainer.DiamondPlains2,{name:"DiamondPlains02",x:5300,y:1250},-90);
      this.mLocationManager.createLocation(this.mLocationContainer.DosCactos1,{name:"DosCactos",x:50,y:2970},100);
      this.mLocationManager.createLocation(this.mLocationContainer.DosCactos2,{name:"DosCactos",x:5755,y:2380},110);
      this.mLocationManager.createLocation(this.mLocationContainer.RockRidge1,{name:"RockRidge",x:50,y:2120},-90);
      this.mLocationManager.createLocation(this.mLocationContainer.RockRidge2,{name:"RockRidge",x:4692,y:2100},-90);
      this.createPlayer(this.mLocationContainer[location]._x,this.mLocationContainer[location]._y,this.mLocationManager.getLocationRotation(location));
      this.mHudContainer.hudClip.miniMap.hideOut._visible = false;
      this.mHudContainer.hudClip.miniMap.goldPanning._visible = false;
      this.mHud.setMiniMap(this.mHudContainer.hudClip.miniMap);
      this.mHud.setMiniMapButton(this.mHudContainer.hudClip.mapButton);
      this.mHud.fadeIn();
      utils.Logger.log("WestMap created : " + arguments,utils.Logger.ALL);
   }
   function createPlayer(playerPositionX, playerPositionY, rotation)
   {
      this.mHorseManager = new horse.HorseManager(this.mMapContainer,this.mPlayerContainer,playerPositionX,playerPositionY);
      this.mHorseManager.addEventListener("PlayerReachedLocation",Delegate.create(this,this.playerReachedLocationEvent));
      var _loc2_ = this.mHorseManager.getPlayer();
      var _loc3_ = _loc2_.getClip();
      if(rotation != undefined)
      {
         _loc2_.setRotation(rotation);
      }
      this.mVirtualCamera.setTarget(this.mMapContainer,_loc3_);
      this.mFlockManager = new shared.FlockManager(this.mFlockContainer,this.mMapGrid,this.mMapContainer);
      this.mFlockManager.setAvoidTargetElement(_loc2_);
      this.mLasso = new horse.Lasso(this.mPlayerContainer,_loc2_,this.mFlockManager);
      this.mLasso.lock(true);
   }
   function allowLasso()
   {
      this.mLasso.lock(false);
   }
   function showGoldPanning()
   {
      this.mLocationContainer.Gold._visible = true;
      this.mHudContainer.hudClip.miniMap.goldPanning._visible = true;
      this.mLocationManager.createLocation(this.mLocationContainer.Gold,{name:"Gold",x:0,y:0},-90);
   }
   function showHideout()
   {
      this.mLocationContainer.Hideout._visible = true;
      this.mHudContainer.hudClip.miniMap.hideOut._visible = true;
      this.mLocationManager.createLocation(this.mLocationContainer.Hideout,{name:"CanyonHideout",x:108,y:1463},90);
   }
   function setupCorralling()
   {
      this.mFlockManager.setHerding(true);
      this.mFlockManager.addEventListener("ElementInPosition",Delegate.create(this,this.cowCorralledEvent));
      this.mFlockManager.createFlock(new flash.geom.Point(1600,5500),1,1,["TopDown/assets/cow.swf"],"TopDown/assets/cow.swf",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(2000,4800),1,1,["TopDown/assets/cow.swf"],"TopDown/assets/cow.swf",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(3000,4700),1,1,["TopDown/assets/cow.swf"],"TopDown/assets/cow.swf",300,300);
      this.mFlockManager.createFlock(new flash.geom.Point(1130,5000),2,2,["TopDown/assets/cow.swf"],"TopDown/assets/cow.swf",300,300);
      this.mFlockManager.setCorralRange(new flash.geom.Point(24,60),new flash.geom.Point(27,64));
   }
   function setupCalfTracking()
   {
      var _loc3_ = this.mMidgroundContainer.attachMovie(this.MIDGROUND_ASSET,"midground",this.mMidgroundContainer.getNextHighestDepth());
      _loc3_.cacheAsBitmap = true;
      this.mLasso.addEventListener("CaughtTarget",Delegate.create(this,this.calfLassoed));
      this.mFlockManager.setHerding(true);
      this.mFlockManager.addEventListener("ElementInPosition",Delegate.create(this,this.calfCorralledEvent));
      var _loc2_ = new horse.mapElement.NPCHorse(this.mFlockContainer,new flash.geom.Point(683,4170),"TopDown/assets/cow.swf",false);
      _loc2_.addEventListener("TargetVisible",Delegate.create(this,this.calfVisibleEvent));
      _loc2_.setCanBringIn(false);
      _loc2_.setTargetVisionRange(horse.mapElement.Horse(this.mHorseManager.getPlayer()).getClip(),220);
      _loc2_.setAvoidRange(150);
      _loc2_.setScale(45);
      _loc2_.setMaxVelocity(8);
      this.mFlockManager.addToFlock(_loc2_);
      this.mFlockManager.setCorralRange(new flash.geom.Point(24,60),new flash.geom.Point(27,64));
   }
   function setupConfrontation()
   {
      this.mLasso.addEventListener("CaughtTarget",Delegate.create(this,this.mustacioLassoed));
      var _loc6_ = this.mHorseManager.getPlayer();
      _loc6_.setPosition(new flash.geom.Point(4007,912));
      _loc6_.setRotation(-135);
      this.mFlockManager.setHerding(true);
      this.mFlockManager.addEventListener("ElementInPosition",Delegate.create(this,this.bossCorralledEvent));
      var _loc2_ = new horse.mapElement.NPCHorse(this.mFlockContainer,new flash.geom.Point(3850,1070),"TopDown/assets/horse.swf",false,1);
      _loc2_.setRotation(45);
      _loc2_.setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_IDLE);
      _loc2_.doCheckHits(false);
      _loc2_.setTargetVisionRange(horse.mapElement.Horse(this.mHorseManager.getPlayer()).getClip(),150);
      _loc2_.addEventListener("TargetVisible",Delegate.create(this,this.mustacioVisibleEvent));
      _loc2_.addEventListener("ReachedFinalWaypoint",Delegate.create(this,this.gangMemberReachedExitEvent));
      _loc2_.setMaxVelocity(11.2);
      _loc2_.setRotationRate(6);
      _loc2_.setAcceleration(1);
      _loc2_.setScale(82);
      var _loc5_ = new horse.mapElement.NPCHorse(this.mFlockContainer,new flash.geom.Point(3785,1020),"TopDown/assets/horse.swf",false,2);
      _loc5_.setRotation(45);
      _loc5_.setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_IDLE);
      _loc5_.doCheckHits(false);
      _loc5_.setMaxVelocity(10.2);
      _loc5_.setRotationRate(6);
      _loc5_.setAcceleration(1);
      _loc5_.addEventListener("ReachedFinalWaypoint",Delegate.create(this,this.gangMemberReachedExitEvent));
      _loc5_.setScale(72);
      var _loc4_ = new horse.mapElement.NPCHorse(this.mFlockContainer,new flash.geom.Point(3795,1150),"TopDown/assets/horse.swf",false,3);
      _loc4_.setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_IDLE);
      _loc4_.setRotation(45);
      _loc4_.doCheckHits(false);
      _loc4_.setMaxVelocity(10.2);
      _loc4_.setRotationRate(6);
      _loc4_.setAcceleration(1);
      _loc4_.addEventListener("ReachedFinalWaypoint",Delegate.create(this,this.finalGangMemberReachedExitEvent));
      _loc4_.setScale(72);
      var _loc3_ = new horse.mapElement.NPCHorse(this.mFlockContainer,new flash.geom.Point(3690,1055),"TopDown/assets/horse.swf",false,4);
      _loc3_.setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_IDLE);
      _loc3_.setRotation(45);
      _loc3_.doCheckHits(false);
      _loc3_.setMaxVelocity(11.2);
      _loc3_.setRotationRate(6);
      _loc3_.setAcceleration(1);
      _loc3_.setScale(72);
      _loc3_.addEventListener("ReachedFinalWaypoint",Delegate.create(this,this.gangMemberReachedExitEvent));
      this.mGangHorses = new Array();
      this.mGangHorses = [_loc2_,_loc5_,_loc4_,_loc3_];
      this.mFlockManager.addToFlock(_loc2_,this.GANG_GROUP_ID);
      this.mFlockManager.addToFlock(_loc5_,this.GANG_GROUP_ID);
      this.mFlockManager.addToFlock(_loc4_,this.GANG_GROUP_ID);
      this.mFlockManager.addToFlock(_loc3_,this.GANG_GROUP_ID);
      this.mBaseScope.camera.scene.char.avatar.completeEvent("west_lostBandits");
   }
   function setupFinale()
   {
      var _loc3_ = this.mHorseManager.getPlayer();
      _loc3_.setPosition(new flash.geom.Point(350,5500));
      _loc3_.setRotation(90);
      this.mLasso.addEventListener("CaughtTarget",Delegate.create(this,this.mustacioLassoed));
      this.mFlockManager.setHerding(true);
      this.mFlockManager.addEventListener("ElementInPosition",Delegate.create(this,this.bossCorralledEvent));
      var _loc2_ = new horse.mapElement.NPCHorse(this.mFlockContainer,new flash.geom.Point(531,5485),"TopDown/assets/horse.swf",false,1);
      _loc2_.addEventListener("TargetVisible",Delegate.create(this,this.mustacioVisibleFinalEvent));
      _loc2_.addEventListener("ReachedFinalWaypoint",Delegate.create(this,this.mustacioDeadEnd));
      _loc2_.addEventListener("LostSightOfTarget",Delegate.create(this,this.mustacioGotAwayEvent));
      _loc2_.setAvoidRange(1000);
      _loc2_.setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_IDLE);
      _loc2_.doCheckHits(false);
      _loc2_.setTargetVisionRange(horse.mapElement.Horse(this.mHorseManager.getPlayer()).getClip(),200);
      _loc2_.setMaxVelocity(11.2);
      _loc2_.setRotationRate(6);
      _loc2_.setAcceleration(1);
      _loc2_.setScale(82);
      _loc2_.setRotation(-100);
      this.mGangHorses = new Array();
      this.mGangHorses[0] = _loc2_;
      this.mFlockManager.addToFlock(_loc2_,this.GANG_GROUP_ID);
      this.mHudContainer.hudClip.miniMap.goldPanning._visible = false;
      this.mHudContainer.hudClip.miniMap.hideOut._visible = false;
      this.mHudContainer.hudClip.miniMap.WestMain1._visible = false;
      this.mHudContainer.hudClip.miniMap.WestMain2._visible = false;
      this.mHudContainer.hudClip.miniMap.DiamondPlains1._visible = false;
      this.mHudContainer.hudClip.miniMap.DiamondPlains2._visible = false;
      this.mHudContainer.hudClip.miniMap.DosCactos1._visible = false;
      this.mHudContainer.hudClip.miniMap.DosCactos2._visible = false;
      this.mHudContainer.hudClip.miniMap.RockRidge1._visible = false;
      this.mHudContainer.hudClip.miniMap.RockRidge2._visible = false;
      this.mLocationContainer.WestMain1._visible = false;
      this.mLocationContainer.WestMain2._visible = false;
      this.mLocationContainer.DiamondPlains1._visible = false;
      this.mLocationContainer.DiamondPlains2._visible = false;
      this.mLocationContainer.DosCactos1._visible = false;
      this.mLocationContainer.DosCactos2._visible = false;
      this.mLocationContainer.RockRidge1._visible = false;
      this.mLocationContainer.RockRidge2._visible = false;
      this.mLocationContainer.Hideout._visible = false;
      this.mLocationContainer.Gold._visible = false;
      this.mFlockManager.setCorralRange(new flash.geom.Point(36,8),new flash.geom.Point(41,13));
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
         this.mHorseManager.update(this.mLock);
         this.mHorseManager.checkTerrainHits(this.mTerrainLayer.wall);
         this.mHorseManager.checkWaterHits(this.mTerrainLayer.water);
         this.mHorseManager.checkFenceHits(this.mTerrainLayer.fence);
         this.mFlockManager.update();
         this.mFlockManager.checkTerrainHits(this.mTerrainLayer.wall,false);
         this.mFlockManager.checkTerrainHits(this.mTerrainLayer.fence,true);
         this.mLasso.update();
         this.mHud.updatePlayerMapPosition(this.mHorseManager.getPlayerPosition());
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
      this.mHorseManager.movePlayerToPosition(e.position,e.scene);
   }
   function locationEntranceRollOverEvent(e)
   {
      if(e.scene.name == "CanyonHideout")
      {
         this.mHud.setPointer("elementName","enter");
      }
      else if(e.scene.name == "Gold")
      {
         this.mHud.setPointer("elementName","examine");
      }
      else
      {
         this.mHud.setPointer("elementName","enter town");
      }
   }
   function playerReachedLocationEvent(e)
   {
      if(e.scene.name == "Gold")
      {
         this.mBaseScope.popup("West/goldPanning.swf",true,true);
      }
      else
      {
         this.exitMap(e.position,e.scene);
      }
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
         this.mLasso.resetLasso();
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
   function bossCorralledEvent(event)
   {
      this.mHud.showSpeechBubble("Now to lock you up for good!",Delegate.create(this,this.bossCorralledComplete));
      this.mBaseScope.camera.scene.char.avatar.completeEvent("west_beatMustachio");
      horse.mapElement.NPCHorse(this.mGangHorses[0]).setTargetPursuitRange(null);
   }
   function bossCorralledComplete()
   {
      this.mBaseScope.camera.scene.char.loadScene("MarshalsOffice",168,430,"West");
   }
   function calfCorralledEvent(event)
   {
      this.mHud.showSpeechBubble("Now don\'t go wanderin\' off again!");
      this.mBaseScope.camera.scene.char.avatar.completeEvent("west_gotCalf");
   }
   function cowCorralledEvent(event)
   {
      this.mTotalCowsCorralled = this.mTotalCowsCorralled + 1;
      if(this.mTotalCowsCorralled == this.MIN_COWS_TO_CORRAL)
      {
         this.mBaseScope.camera.scene.char.avatar.completeEvent("west_gotCattle");
         this.mHud.showSpeechBubble("That\'s the last one!");
      }
      else if(this.mTotalCowsCorralled < this.MIN_COWS_TO_CORRAL)
      {
         this.mHud.showSpeechBubble("That\'s " + this.mTotalCowsCorralled + ", just " + (this.MIN_COWS_TO_CORRAL - this.mTotalCowsCorralled) + " left.");
      }
   }
   function gangMemberReachedExitEvent(e)
   {
      this.mFlockManager.removeElement(e.id,this.GANG_GROUP_ID);
   }
   function finalGangMemberReachedExitEvent(e)
   {
      this.mFlockManager.removeElement(e.id,this.GANG_GROUP_ID);
      this.mHud.showSpeechBubble("Dagnabbit! They got away!",undefined,this.mPlayerDistanceFromCenter);
   }
   function mustacioGotAwayEvent(e)
   {
      horse.mapElement.NPCHorse(this.mGangHorses[0]).setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_AVOID);
      this.mLasso.resetLasso();
      this.mFlockManager.removeElement(e.id,this.GANG_GROUP_ID);
      this.mHud.showSpeechBubble("Darn! He got away again!",Delegate.create(this,this.mustacioEscape));
   }
   function mustacioEscape(e)
   {
      this.mBaseScope.popup("West/loseScreen.swf");
   }
   function mustacioVisibleEvent(e)
   {
      this.lock(true);
      this.mHorseManager.stopPlayer();
      this.mHud.showSpeechBubble("Reach for the sky!",Delegate.create(this,this.gangRun));
   }
   function calfVisibleEvent(e)
   {
      this.lock(true);
      this.mHorseManager.stopPlayer();
      this.mHud.showSpeechBubble("Hah! I finally tracked you down.",Delegate.create(this,this.calfRun,e.target));
   }
   function calfRun(target)
   {
      this.lock(false);
      target.setCanCorral(true);
      target.setCanBringIn(true);
      target.followWayPoints([new flash.geom.Point(615,3554),new flash.geom.Point(1445,3407),new flash.geom.Point(1534,2315),new flash.geom.Point(458,2372)]);
   }
   function mustacioVisibleFinalEvent(e)
   {
      this.lock(true);
      this.mHorseManager.stopPlayer();
      this.mHud.showSpeechBubble("You\'re not gettin\' away this time!",Delegate.create(this,this.mustacioRun));
   }
   function mustacioRun()
   {
      this.lock(false);
      horse.mapElement.NPCHorse(this.mGangHorses[0]).setCanCorral(true);
      horse.mapElement.NPCHorse(this.mGangHorses[0]).followWayPoints([new flash.geom.Point(2913,5360),new flash.geom.Point(3106,5801),new flash.geom.Point(1811,6601),new flash.geom.Point(1278,6779),new flash.geom.Point(750,6424)]);
      horse.mapElement.NPCHorse(this.mGangHorses[0]).setTargetPursuitRange(horse.mapElement.Horse(this.mHorseManager.getPlayer()).getClip(),600);
   }
   function mustacioDeadEnd()
   {
      this.mHorseManager.stopPlayer();
      this.mHud.showSpeechBubble("It\'s the end of the line for you!",Delegate.create(this,this.mustacioWatch));
      horse.mapElement.NPCHorse(this.mGangHorses[0]).setCanBringIn(true);
      horse.mapElement.NPCHorse(this.mGangHorses[0]).setBehaviorState(horse.mapElement.Cow.BEHAVIOR_STATE_WATCH);
      this.mMustacioCaught = true;
   }
   function mustacioWatch()
   {
   }
   function calfLassoed()
   {
      this.mHud.showSpeechBubble("Phew, caught ya!  Now come along little fella.");
   }
   function mustacioLassoed()
   {
      if(this.mMustacioCaught)
      {
         this.mHud.showSpeechBubble("Yer comin\' with me!",Delegate.create(this,this.showJailTarget));
      }
      else
      {
         this.mHud.showSpeechBubble("He\'s moving too fast!");
      }
   }
   function showJailTarget()
   {
      this.mHudContainer.hudClip.miniMap.DiamondPlains1._visible = true;
      this.mHudContainer.hudClip.miniMap.DiamondPlains1._xscale = this.mHudContainer.hudClip.miniMap.DiamondPlains1._yscale = 150;
      this.mHud.showMiniMap(true);
   }
   function gangRun()
   {
      this.lock(false);
      horse.mapElement.NPCHorse(this.mGangHorses[0]).followWayPoints([new flash.geom.Point(2284,1665),new flash.geom.Point(0,1480)]);
      horse.mapElement.NPCHorse(this.mGangHorses[1]).followWayPoints([new flash.geom.Point(2284,1610),new flash.geom.Point(0,1440)]);
      horse.mapElement.NPCHorse(this.mGangHorses[2]).followWayPoints([new flash.geom.Point(2284,1705),new flash.geom.Point(0,1520)]);
      horse.mapElement.NPCHorse(this.mGangHorses[3]).followWayPoints([new flash.geom.Point(2284,1740),new flash.geom.Point(0,1500)]);
      horse.mapElement.NPCHorse(this.mGangHorses[0]).setCanCorral(true);
      horse.mapElement.NPCHorse(this.mGangHorses[1]).setCanCorral(true);
      horse.mapElement.NPCHorse(this.mGangHorses[2]).setCanCorral(true);
      horse.mapElement.NPCHorse(this.mGangHorses[3]).setCanCorral(true);
   }
   function doWin()
   {
      this.mBaseScope.popup("West/promo/win.swf");
   }
}
