class AirChase
{
   var mBackground;
   var mBaseScope;
   var mCamera;
   var mForeground;
   var mGameContainer;
   var mGameTimer;
   var mGunTemperature;
   var mKillsDisplay;
   var mPlaneManager;
   var mScope;
   var mSky;
   var mTimerClip;
   var mUIContainer;
   static var STAGE_WIDTH = 640;
   static var STAGE_HEIGHT = 480;
   static var GAME_AREA_WIDTH = STAGE_WIDTH * 4;
   static var GAME_AREA_HEIGHT = STAGE_HEIGHT * 4;
   var mTemperatureOverheatingStage = 0;
   var TIMER_ASSET = "timerClip";
   function AirChase(scope, baseScope)
   {
      utils.Logger.log("AirChase :: init : " + scope,utils.Logger.ALL);
      this.mScope = scope;
      this.mBaseScope = baseScope;
      this.mSky = this.mScope.attachMovie("sky","sky",this.mScope.getNextHighestDepth());
      this.mSky.cacheAsBitmap = true;
      this.mGameContainer = this.mScope.createEmptyMovieClip("gameContainer",this.mScope.getNextHighestDepth());
      this.mUIContainer = this.mScope.createEmptyMovieClip("uiContainer",this.mScope.getNextHighestDepth());
      this.mForeground = this.mGameContainer.attachMovie("foreground","foreground",this.mGameContainer.getNextHighestDepth());
      this.mForeground.cacheAsBitmap = true;
      this.resetTemperatureDisplay();
      this.mPlaneManager = new PlaneManager(this.mGameContainer);
      this.mPlaneManager.addEventListener("gameWin",Delegate.create(this,this.gameWinEvent));
      this.mPlaneManager.addEventListener("gameOver",Delegate.create(this,this.gameOverEvent));
      this.mPlaneManager.addEventListener("updateKills",Delegate.create(this,this.updateKillsEvent));
      this.setArrow();
      this.mCamera = new fx.VirtualCamera(this.mGameContainer,STAGE_WIDTH,STAGE_HEIGHT,0,0,GAME_AREA_WIDTH,GAME_AREA_HEIGHT);
      this.mCamera.addPlane(this.mSky,0.0625);
      this.mPlaneManager.camera = this.mCamera;
      this.showScreen("start");
   }
   function destroy()
   {
      this.cleanUp();
      this.mPlaneManager.removeEventListener("gameWin",this.gameWinEvent);
      this.mPlaneManager.removeEventListener("gameOver",this.gameOverEvent);
      this.mPlaneManager.removeEventListener("updateKills",this.updateKillsEvent);
      this.mPlaneManager.destroy();
      this.mPlaneManager = null;
      this.mCamera.destroy();
      this.mGameTimer.stopTimer();
      delete this.mGameContainer.onEnterFrame;
      this.mScope = null;
      this.mBaseScope = null;
      this.mGameContainer = null;
      this.mBackground = null;
      this.mForeground = null;
      this.mSky = null;
      this.mUIContainer = null;
      this.mGunTemperature = null;
      this.mKillsDisplay = null;
      this.mGameTimer = null;
      this.mTimerClip = null;
   }
   function updateTemperatureDisplay(percentOfMax)
   {
      if(percentOfMax > 0)
      {
         if(this.mGunTemperature._alpha == 0)
         {
            caurina.transitions.Tweener.addTween(this.mGunTemperature,{_alpha:100,time:0.5});
         }
         this.mGunTemperature.total._xscale = percentOfMax * 100;
         if(this.mTemperatureOverheatingStage < 2)
         {
            if(percentOfMax > 0.5)
            {
               this.mTemperatureOverheatingStage = 1;
               caurina.transitions.Tweener.addTween(this.mGunTemperature.total,{_color:16750848,time:2});
            }
            else if(this.mTemperatureOverheatingStage > 0)
            {
               caurina.transitions.Tweener.addTween(this.mGunTemperature.total,{_color:null,time:2});
            }
         }
         if(percentOfMax == 1)
         {
            this.overheatTemperatureDisplay();
         }
      }
      else
      {
         this.mTemperatureOverheatingStage = 0;
         caurina.transitions.Tweener.addTween(this.mGunTemperature,{_alpha:0,time:0.5});
         caurina.transitions.Tweener.addTween(this.mGunTemperature.total,{_color:null,time:0.5});
      }
   }
   function overheatTemperatureDisplay()
   {
      this.mTemperatureOverheatingStage = 2;
      caurina.transitions.Tweener.addTween(this.mGunTemperature.total,{_color:16711680,time:0.5});
      this.flashTempDisplay();
   }
   function flashTempDisplay()
   {
      var _loc2_;
      if(this.mTemperatureOverheatingStage == 2)
      {
         _loc2_ = 100;
         if(this.mGunTemperature._alpha == 100)
         {
            _loc2_ = 10;
         }
         caurina.transitions.Tweener.addTween(this.mGunTemperature,{time:0.15,_alpha:_loc2_,onComplete:Delegate.create(this,this.flashTempDisplay)});
      }
   }
   function setHand()
   {
      this.mBaseScope.useArrow();
   }
   function setArrow()
   {
      this.mBaseScope.pointer.gotoAndStop("target");
   }
   function enterFrameEvent()
   {
      this.mPlaneManager.update(this.mCamera.getClipOffset());
      this.mCamera.update();
   }
   function start()
   {
      this.updateKillsEvent({total:0});
      this.mPlaneManager.start();
      var _loc2_ = this.mPlaneManager.getPlayer();
      this.mCamera.setTarget(_loc2_.getClip());
      this.removeScreen();
      this.showTimer();
      this.startTimer();
      this.mGameContainer.onEnterFrame = Delegate.create(this,this.enterFrameEvent);
   }
   function reStart()
   {
      this.resetTemperatureDisplay();
      this.removeScreen();
      this.mPlaneManager.clear();
      this.start();
   }
   function resetTemperatureDisplay()
   {
      this.mTemperatureOverheatingStage = 0;
      this.mGunTemperature.total._xscale = 0;
      this.mGunTemperature._alpha = 0;
   }
   function showScreen(screen)
   {
      var _loc2_ = this.mUIContainer.attachMovie(screen,"uiScreen",this.mUIContainer.getNextHighestDepth());
      trace("showScreen : " + _loc2_);
      _loc2_.start._alpha = 0;
      _loc2_.info._alpha = 0;
      caurina.transitions.Tweener.addTween(_loc2_.start,{_alpha:100,transition:"linear",time:1});
      caurina.transitions.Tweener.addTween(_loc2_.info,{_alpha:100,transition:"linear",time:1});
      switch(screen)
      {
         case "start":
            _loc2_.btnBegin.onRelease = Delegate.create(this,this.start);
            break;
         case "lose":
            _loc2_.btnTryAgain.onRelease = Delegate.create(this,this.reStart);
            _loc2_.btnGiveUp.onRelease = Delegate.create(this,this.gameGiveUp);
            break;
         case "win":
            _loc2_.btnContinue.onRelease = Delegate.create(this,this.gameContinue);
         default:
            return;
      }
   }
   function removeScreen()
   {
      this.mUIContainer.uiScreen.removeMovieClip();
   }
   function gameWinEvent(e)
   {
      trace("GAME WIN!");
      this.showScreen("win");
      this.cleanUp();
   }
   function gameOverEvent(e)
   {
      trace("GAME OVER!");
      this.showScreen("lose");
      this.cleanUp();
   }
   function gameGiveUp(e)
   {
      this.mBaseScope.camera.scene.loseAirChase();
   }
   function gameContinue(e)
   {
      this.mBaseScope.camera.scene.winAirChase();
   }
   function updateKillsEvent(event)
   {
      this.mKillsDisplay.total.text = event.total;
   }
   function cleanUp()
   {
      this.mGameTimer.stopTimer();
      delete this.mGameContainer.onEnterFrame;
      this.mPlaneManager.destroy();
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
