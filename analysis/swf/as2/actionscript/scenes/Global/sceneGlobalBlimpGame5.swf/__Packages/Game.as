class Game
{
   var mActorManager;
   var mBaseScope;
   var mBuildingContainer;
   var mBuildingManager;
   var mBuildingVector;
   var mCannonContainer;
   var mCannonManager;
   var mCharacterDialog;
   var mForeground;
   var mForegroundVector;
   var mGameData;
   var mGameTimer;
   var mLifeLevel;
   var mMap;
   var mMapContainer;
   var mMineContainer;
   var mMineManager;
   var mPyro;
   var mRockContainer;
   var mRockManager;
   var mScope;
   var mTimerClip;
   var mUIContainer;
   var mWaterLevel;
   static var STAGE_WIDTH = 640;
   static var STAGE_HEIGHT = 480;
   static var GAME_AREA_WIDTH = 2000;
   static var GAME_AREA_HEIGHT = STAGE_HEIGHT;
   var mPaused = false;
   var mPlayerInWater = false;
   var mSplashCounter = 0;
   var mStartWait = 0;
   var REFILL_RATE = 4;
   var TIMER_ASSET = "timerClip";
   function Game(baseScope, scope, level, continuingGame)
   {
      utils.Logger.log("Game :: init : " + scope,utils.Logger.ALL);
      this.mBaseScope = baseScope;
      this.mScope = scope;
      this.mGameData = new GameData(level);
      GAME_AREA_WIDTH = this.mGameData.area.width;
      GAME_AREA_HEIGHT = this.mGameData.area.height;
      this.mMapContainer = this.mScope.createEmptyMovieClip("mapContainer",this.mScope.getNextHighestDepth());
      this.loadUI(this.mGameData.final);
      this.mMap = new Map(this.mMapContainer);
      this.mBuildingVector = this.mMapContainer.attachMovie("buildingLayer","buildingLayer",this.mMapContainer.getNextHighestDepth());
      this.mBuildingContainer = this.mMapContainer.createEmptyMovieClip("buildingContainer",this.mMapContainer.getNextHighestDepth());
      utils.ImageUtils.convertToTiledBitmap(this.mBuildingVector,this.mBuildingContainer,GAME_AREA_WIDTH,GAME_AREA_HEIGHT,undefined,undefined,undefined,true);
      if(!this.mGameData.final)
      {
         this.mBuildingManager = new BuildingManager(this.mBuildingContainer,this.mBuildingVector);
         this.mBuildingManager.addEventListener("buildingDestroyed",Delegate.create(this,this.buildingRemovedEvent));
         this.mBuildingManager.addEventListener("buildingBurning",Delegate.create(this,this.buildingBurningEvent));
         this.mBuildingManager.addEventListener("buildingExtinguished",Delegate.create(this,this.buildingRemovedEvent));
         this.mBuildingManager.setRepairRate(this.mGameData.repairRate);
         this.mBuildingManager.setBurnRate(this.mGameData.burnRate);
      }
      else
      {
         this.mCannonContainer = this.mMapContainer.attachMovie("cannonLayer","cannonLayer",this.mMapContainer.getNextHighestDepth());
      }
      this.mActorManager = new ActorManager(this.mMapContainer);
      this.mActorManager.final = this.mGameData.final;
      this.mActorManager.map = this.mMap;
      this.mActorManager.baseScope = this.mBaseScope;
      if(!this.mGameData.final)
      {
         this.mActorManager.setBuildingManager(this.mBuildingManager);
      }
      this.mActorManager.addEventListener("gameWin",Delegate.create(this,this.gameWinEvent));
      this.mActorManager.addEventListener("gameOver",Delegate.create(this,this.gameOverEvent));
      this.mActorManager.addEventListener("EnemyReachedPoint",Delegate.create(this,this.enemyReachedPointEvent));
      this.mMineContainer = this.mMapContainer.attachMovie("mineLayer","mineLayer",this.mMapContainer.getNextHighestDepth());
      if(this.mMineContainer)
      {
         this.mMineManager = new MineManager(this.mMineContainer);
         this.mActorManager.setMineManager(this.mMineManager);
      }
      if(this.mGameData.final)
      {
         this.mRockContainer = this.mMapContainer.attachMovie("rockLayer","rockLayer",this.mMapContainer.getNextHighestDepth());
         this.mRockManager = new RockManager(this.mRockContainer);
         this.mActorManager.setRockManager(this.mRockManager);
         this.mActorManager.addEventListener("updateKills",Delegate.create(this,this.bossDestroyedEvent));
         this.mCannonManager = new CannonManager(this.mCannonContainer);
         this.mActorManager.setCannonManager(this.mCannonManager);
         this.mMineContainer.cloud1._alpha = 0;
         this.mMineContainer.cloud2._alpha = 0;
         this.mMineContainer.bolt1._alpha = 0;
         this.mMineContainer.bolt2._alpha = 0;
         this.mMineContainer.bolt3._alpha = 0;
         this.mMineContainer.bolt4._alpha = 0;
      }
      this.mForegroundVector = this.mMapContainer.attachMovie("foreground","foregroundVector",this.mMapContainer.getNextHighestDepth());
      this.mForeground = this.mMapContainer.createEmptyMovieClip("foreground",this.mMapContainer.getNextHighestDepth());
      utils.ImageUtils.convertToTiledBitmap(this.mForegroundVector,this.mForeground,undefined,undefined,undefined,undefined,undefined,true);
      this.setArrow();
      caurina.transitions.properties.ColorShortcuts.init();
      this.mPyro = new fx.Pyro(this.mForeground);
      if(!continuingGame)
      {
         this.showScreen("start");
      }
      else
      {
         this.mScope.onEnterFrame = Delegate.create(this,this.delayedStart);
      }
      this.mCharacterDialog = new CharacterDialog(this.mUIContainer,Map.EXTERNAL_ASSET_PREFIX + "dialog.swf");
      this.mCharacterDialog.addEventListener("Complete",Delegate.create(this,this.loseGame));
   }
   function destroy()
   {
      this.cleanUp();
      this.mActorManager.removeEventListener("gameWin",Delegate.create(this,this.gameWinEvent));
      this.mActorManager.removeEventListener("gameOver",Delegate.create(this,this.gameOverEvent));
      this.mActorManager.removeEventListener("updateKills",Delegate.create(this,this.updateKillsEvent));
      this.mActorManager.destroy();
      this.mActorManager = null;
      this.mGameTimer.stopTimer();
      delete this.mScope.onEnterFrame;
      this.mScope = null;
      this.mBaseScope = null;
      this.mUIContainer = null;
      this.mGameTimer = null;
      this.mTimerClip = null;
   }
   function setHand()
   {
      this.mBaseScope.useArrow();
   }
   function setArrow()
   {
      this.mBaseScope.pointer.gotoAndStop("target");
   }
   function pauseGame(pause)
   {
      if(pause == undefined)
      {
         pause = true;
      }
      this.mPaused = pause;
   }
   function start(restarting)
   {
      this.updateKillsEvent({total:0});
      if(!restarting)
      {
         this.mBuildingManager.addBuildings();
         this.mMineManager.addMines();
         this.mCannonManager.addElements();
      }
      this.mActorManager.start();
      var _loc2_ = this.mActorManager.getPlayer();
      this.mCannonManager.setTarget(_loc2_.getClip());
      this.removeScreen();
      this.mScope.onEnterFrame = Delegate.create(this,this.enterFrameEvent);
   }
   function reStart(easyMode)
   {
      trace("damage : reStart");
      this.mBuildingManager.reset();
      this.mMineManager.reset();
      this.removeScreen();
      this.mActorManager.clear();
      this.mWaterLevel.total._xscale = 100;
      this.mLifeLevel.total._xscale = 0;
      this.mActorManager.setEasyMode(easyMode);
      this.start(true);
   }
   function gameGiveUp(e)
   {
      this.cleanUp();
      if(_root.char.avatar.FunBrain_so.data.lastRoom != undefined)
      {
         this.mBaseScope.camera.scene.char.loadScene(this.mBaseScope.camera.scene.char.avatar.FunBrain_so.data.lastRoom);
      }
      else
      {
         this.mBaseScope.popup("travelmap.swf");
      }
   }
   function gameContinue(e)
   {
      this.reStart();
   }
   function loadUI(final)
   {
      this.mUIContainer = this.mScope.createEmptyMovieClip("uiContainer",this.mScope.getNextHighestDepth());
      this.mWaterLevel = this.mUIContainer.createEmptyMovieClip("waterLevel",this.mUIContainer.getNextHighestDepth());
      this.mLifeLevel = this.mUIContainer.createEmptyMovieClip("lifeLevel",this.mUIContainer.getNextHighestDepth());
      var _loc2_ = new MovieClipLoader();
      var _loc3_ = new Object();
      _loc2_.addListener(_loc3_);
      _loc3_.onLoadInit = Delegate.create(this,this.setupUI);
      _loc2_.loadClip(Map.EXTERNAL_ASSET_PREFIX + "lifeLevel.swf",this.mLifeLevel);
      if(!final)
      {
         _loc2_.loadClip(Map.EXTERNAL_ASSET_PREFIX + "waterLevel.swf",this.mWaterLevel);
      }
   }
   function setupUI(clip)
   {
      if(this.mWaterLevel.total)
      {
         this.mActorManager.setWaterLevelUIClip(this.mWaterLevel.total);
         this.mWaterLevel.total._xscale = 100;
         this.mWaterLevel._x = STAGE_WIDTH - this.mWaterLevel._width - 10;
         this.mWaterLevel._y = this.mWaterLevel._height + 5;
      }
      if(this.mLifeLevel.total)
      {
         this.mActorManager.setLifeLevelUIClip(this.mLifeLevel.total);
         this.mLifeLevel.total._xscale = 0;
         this.mLifeLevel._x = STAGE_WIDTH - this.mLifeLevel._width - 10;
         this.mLifeLevel._y = 10;
      }
   }
   function checkWaterHits(clip)
   {
      return clip.hitTest(this.mForegroundVector.water);
   }
   function enterFrameEvent()
   {
      var _loc2_;
      var _loc6_;
      var _loc3_;
      var _loc4_;
      if(!this.mPaused)
      {
         this.mActorManager.update(this.mMap.getCameraOffset());
         this.mBuildingManager.update(this.mMap.getCameraOffset());
         this.mMap.update();
         _loc2_ = this.mActorManager.getPlayer();
         _loc6_ = this.mActorManager.getEnemy();
         _loc3_ = _loc2_.getClip();
         _loc4_ = _loc2_.getVelocity();
         if(this.checkWaterHits(_loc3_))
         {
            if(Math.abs(_loc4_.x) > 2 || !this.mPlayerInWater)
            {
               if(this.mSplashCounter == 2)
               {
                  this.mSplashCounter = 0;
                  this.mPlayerInWater = true;
                  this.mPyro.createParticleBurst(_loc3_._x + utils.Utils.getRandomNumber(-20,20),this.mForegroundVector.water._y + utils.Utils.getRandomNumber(-10,10),6,undefined,12376809,{gravity:0.0001});
               }
               else
               {
                  this.mSplashCounter++;
               }
            }
            if(this.mWaterLevel.total._xscale < 100)
            {
               this.mWaterLevel.total._xscale += this.REFILL_RATE;
            }
            else
            {
               this.mWaterLevel.total._xscale = 100;
            }
         }
         else
         {
            this.mPlayerInWater = false;
         }
         if(!_loc2_.isCrashing() && this.checkWaterHits(_loc2_.getHitClip()))
         {
            _loc4_.y = -2;
         }
         if(this.mWaterLevel.total._xscale > 0)
         {
            this.mWaterLevel.refill._visible = false;
            this.mWaterLevel.refill.stop();
         }
         else
         {
            this.mWaterLevel.refill._visible = true;
            this.mWaterLevel.refill.play();
         }
         this.mPyro.updateParticleBurst();
      }
   }
   function showScreen(screen)
   {
      switch(screen)
      {
         case "start":
            this.mBaseScope.popup("BlimpGame/start.swf");
            break;
         case "lose":
            this.mBaseScope.popup("BlimpGame/lose.swf");
            break;
         case "win":
            this.mBaseScope.popup("BlimpGame/win.swf");
      }
      this.mBaseScope.popupClip._alpha = 0;
      caurina.transitions.Tweener.addTween(this.mBaseScope.popupClip,{time:0.3,_alpha:100});
   }
   function removeScreen()
   {
      this.mBaseScope.closePopup();
   }
   function burnBuilding(buildingClip, burn, setState)
   {
      var _loc2_;
      var _loc3_;
      if(buildingClip._visible)
      {
         _loc2_ = null;
         _loc3_ = null;
         if(burn)
         {
            _loc2_ = 16711680;
         }
         if(!setState)
         {
            _loc3_ = Delegate.create(this,this.burnBuilding,buildingClip,!burn);
         }
         caurina.transitions.Tweener.addTween(buildingClip,{_color:_loc2_,time:0.5,onComplete:_loc3_});
      }
   }
   function gameWinEvent(e)
   {
      if(this.mBaseScope.camera.level == "final")
      {
         this.showScreen("win");
         this.cleanUp();
      }
      else
      {
         this.mBaseScope.camera.level = Number(this.mBaseScope.camera.level) + 1;
         this.mBaseScope.popup("BlimpGame/dialog.swf");
      }
   }
   function gameOverEvent(e)
   {
      var _loc4_ = ["Another day, another victory!","Ha ha! You\'ll never defeat me!","Resistance is futile!","I possess power you can only dream of!","Another falls before the might of Cumulo!"];
      var _loc3_ = utils.Utils.pickRandomElement(_loc4_);
      var _loc2_ = new entity.character.NpcLook();
      _loc2_.fullLook = [1,16506827,6701349,"open","angry",1,"Tcumulos","Tcumulos","Tcumulos","Tcumulos",155,1,1,"Tcumulos"];
      this.mCharacterDialog.show(_loc2_,_loc3_);
   }
   function loseGame()
   {
      if(this.mBaseScope.camera.level == "final")
      {
         this.mBaseScope.camera.level = 4;
      }
      this.showScreen("lose");
      this.cleanUp();
   }
   function buildingRemovedEvent(e)
   {
      var _loc3_;
      var _loc4_;
      if(e.remaining == 0)
      {
         _loc3_ = this.mBuildingManager.getBuildingLocations();
         _loc4_ = Math.ceil(_loc3_.length * 0.5);
         if(e.saved < _loc4_)
         {
            _global.setTimeout(Delegate.create(this,this.gameOverEvent),500);
         }
         else
         {
            _global.setTimeout(Delegate.create(this,this.gameWinEvent),2000);
         }
      }
   }
   function buildingBurningEvent(e)
   {
   }
   function updateKillsEvent(event)
   {
   }
   function enemyReachedPointEvent(event)
   {
      if(event.point == 1 && this.mBaseScope.camera.level == 0)
      {
         this.mBaseScope.popup("BlimpGame/dialog.swf");
      }
   }
   function bossDestroyedEvent(event)
   {
      this.mBaseScope.camera.level = "final";
      _global.setTimeout(Delegate.create(this,this.mBaseScope.popup,"BlimpGame/dialog.swf"),200);
   }
   function cleanUp()
   {
      this.mGameTimer.stopTimer();
      delete this.mScope.onEnterFrame;
      this.mActorManager.destroy();
   }
   function showTimer()
   {
      this.mTimerClip = this.mUIContainer.attachMovie(this.TIMER_ASSET,this.TIMER_ASSET,this.mUIContainer.getNextHighestDepth());
      this.mTimerClip._x = STAGE_WIDTH - (this.mTimerClip._width + 20);
      this.mGameTimer = new GameTimer(this.mScope,this.mTimerClip,this.mTimerClip.time,1000,60000,0,true);
      this.mGameTimer.addEventListener("TimesUp",Delegate.create(this,this.gameWinEvent));
   }
   function startTimer()
   {
      this.mGameTimer.startTimer();
   }
   function delayedStart()
   {
      if(this.mStartWait > 5)
      {
         this.start();
      }
      else
      {
         this.mStartWait++;
      }
   }
}
