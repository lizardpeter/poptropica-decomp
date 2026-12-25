class DragonBattle
{
   var mActorManager;
   var mBaseScope;
   var mBuildingContainer;
   var mBuildingManager;
   var mForeground;
   var mGameTimer;
   var mMap;
   var mMapContainer;
   var mMiniMap;
   var mMiniMapHeightRatio;
   var mMiniMapWidthRatio;
   var mScope;
   var mSmokeCloudContainer;
   var mTimerClip;
   var mUIContainer;
   var mWaterLevel;
   static var STAGE_WIDTH = 640;
   static var STAGE_HEIGHT = 480;
   static var GAME_AREA_WIDTH = STAGE_WIDTH * 4;
   static var GAME_AREA_HEIGHT = STAGE_HEIGHT * 4;
   var MINIMAP_WIDTH = 128;
   var MINIMAP_HEIGHT = 96;
   var mPaused = false;
   var REFILL_RATE = 2;
   var TIMER_ASSET = "timerClip";
   function DragonBattle(baseScope, scope)
   {
      utils.Logger.log("DragonBattle :: init : " + scope,utils.Logger.ALL);
      this.mBaseScope = baseScope;
      this.mScope = scope;
      this.mMapContainer = this.mScope.createEmptyMovieClip("mapContainer",this.mScope.getNextHighestDepth());
      this.mUIContainer = this.mScope.createEmptyMovieClip("uiContainer",this.mScope.getNextHighestDepth());
      this.mWaterLevel = this.mUIContainer.attachMovie("bar","waterLevel",this.mUIContainer.getNextHighestDepth());
      this.mWaterLevel._x = STAGE_WIDTH - this.mWaterLevel._width - 10;
      this.mWaterLevel._y = 10;
      this.mWaterLevel.total._xscale = 100;
      this.mMiniMap = this.mUIContainer.attachMovie("miniMap","miniMap",this.mUIContainer.getNextHighestDepth());
      for(var _loc2_ in this.mMiniMap.buildings)
      {
         this.mMiniMap.buildings[_loc2_]._visible = true;
      }
      this.mMiniMap._x = this.mWaterLevel._x;
      this.mMiniMap._y = this.mWaterLevel._y + 21;
      this.mMap = new Map(this.mMapContainer);
      this.mBuildingContainer = this.mMapContainer.attachMovie("buildingLayer","buildingLayer",this.mMapContainer.getNextHighestDepth(),{_y:GAME_AREA_HEIGHT});
      this.mBuildingContainer.cacheAsBitmap = true;
      this.mActorManager = new ActorManager(this.mMapContainer);
      this.mSmokeCloudContainer = this.mMapContainer.attachMovie("smokeClouds","smokeClouds",this.mMapContainer.getNextHighestDepth());
      this.mSmokeCloudContainer.cacheAsBitmap = true;
      this.mForeground = this.mMapContainer.attachMovie("foreground","foreground",this.mMapContainer.getNextHighestDepth());
      this.mForeground.cacheAsBitmap = true;
      this.mActorManager.setWaterLevelUIClip(this.mWaterLevel.total);
      this.mActorManager.addEventListener("gameWin",Delegate.create(this,this.gameWinEvent));
      this.mActorManager.addEventListener("gameOver",Delegate.create(this,this.gameOverEvent));
      this.mActorManager.addEventListener("updateKills",Delegate.create(this,this.updateKillsEvent));
      this.mBuildingManager = new BuildingManager(this.mBuildingContainer);
      this.mBuildingManager.addEventListener("buildingDestroyed",Delegate.create(this,this.buildingDestroyedEvent));
      this.mBuildingManager.addEventListener("buildingBurning",Delegate.create(this,this.buildingBurningEvent));
      this.mBuildingManager.addEventListener("buildingExtinguished",Delegate.create(this,this.buildingExtinguishedEvent));
      this.mActorManager.setBuildingManager(this.mBuildingManager);
      this.setArrow();
      this.mMiniMapWidthRatio = this.MINIMAP_WIDTH / GAME_AREA_WIDTH;
      this.mMiniMapHeightRatio = this.MINIMAP_HEIGHT / GAME_AREA_HEIGHT;
      FrameTimer.init(this.mScope);
      caurina.transitions.properties.ColorShortcuts.init();
      this.showScreen("start");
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
   function checkCloudHits(clip)
   {
      for(var _loc3_ in this.mForeground)
      {
         if(clip.hitTest(this.mForeground[_loc3_]))
         {
            return true;
         }
      }
      return false;
   }
   function updatePlayerMapPosition(position)
   {
      this.mMiniMap.player._x = position.x * this.mMiniMapWidthRatio;
      this.mMiniMap.player._y = position.y * this.mMiniMapHeightRatio;
   }
   function updateEnemyMapPosition(position)
   {
      this.mMiniMap.enemy._x = position.x * this.mMiniMapWidthRatio;
      this.mMiniMap.enemy._y = position.y * this.mMiniMapHeightRatio;
   }
   function enterFrameEvent()
   {
      var _loc2_;
      var _loc3_;
      if(!this.mPaused)
      {
         this.mActorManager.update(this.mMap.getCameraOffset());
         this.mBuildingManager.update(this.mMap.getCameraOffset());
         this.mMap.update();
         _loc2_ = this.mActorManager.getPlayer();
         _loc3_ = this.mActorManager.getEnemy();
         this.updatePlayerMapPosition(_loc2_.getPosition());
         this.updateEnemyMapPosition(_loc3_.getPosition());
         if(this.mWaterLevel.total._xscale < 100)
         {
            if(this.checkCloudHits(_loc2_.getClip()))
            {
               this.mWaterLevel.total._xscale += this.REFILL_RATE;
            }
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
      }
   }
   function start()
   {
      this.updateKillsEvent({total:0});
      this.mActorManager.start();
      var _loc2_ = this.mActorManager.getPlayer();
      this.mMap.setCameraTarget(_loc2_.getClip());
      this.removeScreen();
      this.mScope.onEnterFrame = Delegate.create(this,this.enterFrameEvent);
   }
   function reStart(easyMode)
   {
      this.mBuildingManager.reset();
      this.removeScreen();
      this.mActorManager.clear();
      this.mWaterLevel.total._xscale = 100;
      for(var _loc2_ in this.mMiniMap.buildings)
      {
         this.mMiniMap.buildings[_loc2_]._visible = true;
         this.burnBuilding(this.mMiniMap.buildings[_loc2_],false,true);
      }
      this.mActorManager.setEasyMode(easyMode);
      this.start();
   }
   function showScreen(screen)
   {
      trace("show screen : " + screen + " : " + ui);
      var ui = this.mUIContainer.attachMovie(screen,"uiScreen",this.mUIContainer.getNextHighestDepth());
      ui._alpha = 0;
      caurina.transitions.Tweener.addTween(ui,{time:0.3,_alpha:100});
      trace("show screen : " + screen + " : " + ui);
      switch(screen)
      {
         case "start":
            ui.btnBegin.onRelease = Delegate.create(this,this.start);
            break;
         case "lose":
            ui.btnTryAgain.onRelease = Delegate.create(this,this.reStart);
            ui.btnTryAgainEasy.onRelease = Delegate.create(this,this.reStart,true);
            ui.btnGiveUp.onRelease = Delegate.create(this,this.gameGiveUp);
            break;
         case "win":
            ui.btnContinue.onRelease = Delegate.create(this,this.gameContinue);
         default:
            return;
      }
   }
   function removeScreen()
   {
      this.mUIContainer.uiScreen.removeMovieClip();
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
      trace("GAME WIN!");
      this.mBaseScope.camera.scene.char.avatar.completeEvent("japan_WonDragonBattle","Japan");
      this.showScreen("win");
      this.cleanUp();
   }
   function gameOverEvent(e)
   {
      trace("GAME OVER!!!!!!!!!!!!");
      this.showScreen("lose");
      this.cleanUp();
   }
   function buildingDestroyedEvent(e)
   {
      if(e.remaining == 0)
      {
         this.gameOverEvent();
      }
      caurina.transitions.Tweener.removeTweens(this.mMiniMap.buildings[e.name]);
      this.mMiniMap.buildings[e.name]._visible = false;
   }
   function buildingBurningEvent(e)
   {
      if(this.mMiniMap.buildings[e.name]._visible && !caurina.transitions.Tweener.isTweening(this.mMiniMap.buildings[e.name]))
      {
         this.burnBuilding(this.mMiniMap.buildings[e.name],true);
      }
   }
   function buildingExtinguishedEvent(e)
   {
      caurina.transitions.Tweener.removeTweens(this.mMiniMap.buildings[e.name]);
      this.burnBuilding(this.mMiniMap.buildings[e.name],false,true);
   }
   function gameGiveUp(e)
   {
      this.mBaseScope.camera.scene.char.loadScene("Mtfuji",120,1856,"Japan");
   }
   function gameContinue(e)
   {
      this.mBaseScope.camera.scene.char.loadScene("EdoEast",1838,1805,"Japan");
   }
   function updateKillsEvent(event)
   {
      var _loc2_;
      if(event.total > 0)
      {
         _loc2_ = this.mActorManager.getEnemy();
         this.mMap.setCameraTarget(_loc2_.getClip());
      }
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
}
