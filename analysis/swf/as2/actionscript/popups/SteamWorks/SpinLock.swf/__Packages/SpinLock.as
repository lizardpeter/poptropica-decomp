class SpinLock
{
   static var mBackgroundContainer;
   static var mBaseScope;
   static var mGameContainer;
   static var mScope;
   static var mUIContainer;
   static var mWheelIndex = 0;
   static var SCREEN_WIDTH = 640;
   static var SCREEN_HEIGHT = 480;
   static var MIN_SCALE = 80;
   static var MAX_SCALE = 400;
   static var MIN_VELOCITY = 4;
   static var MAX_VELOCITY = 6;
   static var MIN_ACCELERATION = 0.5;
   static var MAX_ACCELERATION = 1;
   static var WHEEL_ASSETS = ["wheel0","wheel1","wheel2","wheel3"];
   static var TOTAL_WHEELS = 4;
   static var TOTAL_SEGMENTS = 10;
   function SpinLock()
   {
   }
   static function init(scope, baseScope)
   {
      mScope = scope;
      mBaseScope = baseScope;
      mBackgroundContainer = mScope.attachMovie("zones","background",mScope.getNextHighestDepth());
      mGameContainer = mScope.attachMovie("gameContainer","gameContainer",mScope.getNextHighestDepth());
      mUIContainer = mScope.createEmptyMovieClip("uiContainer",mScope.getNextHighestDepth());
      WheelManager.init(mGameContainer);
      WheelManager.setTotalSegments(TOTAL_SEGMENTS);
      WheelManager.createLock(TOTAL_WHEELS,new flash.geom.Point(SCREEN_WIDTH * 0.5,SCREEN_HEIGHT * 0.5),MIN_SCALE,MAX_SCALE,MIN_VELOCITY,MAX_VELOCITY,MIN_ACCELERATION,MAX_ACCELERATION,WHEEL_ASSETS);
      WheelManager.addEventListener("sequenceValid",sequenceValidEvent);
      WheelManager.addEventListener("sequenceInvalid",sequenceInvalidEvent);
      WheelManager.addEventListener("UpdateSequence",updateSequenceEvent);
      setArrow();
      start();
   }
   static function updateSequenceEvent(event)
   {
      stopLockDisplay(mWheelIndex,event.segment + 1);
      mWheelIndex++;
      if(mWheelIndex < TOTAL_WHEELS)
      {
         spinLockDisplay(mWheelIndex);
      }
   }
   static function resetLockDisplays()
   {
      var _loc1_ = 0;
      while(_loc1_ < 4)
      {
         stopLockDisplay(_loc1_,1);
         _loc1_ = _loc1_ + 1;
      }
   }
   static function spinLockDisplay(id)
   {
      mGameContainer["lock" + id].play();
   }
   static function stopLockDisplay(id, frame)
   {
      mGameContainer["lock" + id].gotoAndStop(frame);
   }
   static function start()
   {
      mWheelIndex = 0;
      resetLockDisplays();
      WheelManager.start();
      mGameContainer.onEnterFrame = Delegate.create(SpinLock,update);
      spinLockDisplay(0);
   }
   static function reStart()
   {
      resetLockDisplays();
      mWheelIndex = 0;
      WheelManager.resetWheelColors();
      WheelManager.resetWheels();
      spinLockDisplay(0);
   }
   static function update()
   {
      WheelManager.update();
   }
   static function setHand()
   {
      mBaseScope.useArrow();
   }
   static function setArrow()
   {
      mBaseScope.pointer.gotoAndStop("arrow");
   }
   static function showScreen(screen)
   {
      var _loc1_ = mUIContainer.attachMovie(screen,"uiScreen",mUIContainer.getNextHighestDepth());
      switch(screen)
      {
         case "start":
            _loc1_.start.onRelease = Delegate.create(SpinLock,start);
            break;
         case "win":
            _loc1_.start.onRelease = Delegate.create(SpinLock,reStart);
            break;
         case "lose":
            _loc1_.start.onRelease = Delegate.create(SpinLock,reStart);
         default:
            return;
      }
   }
   static function removeScreen()
   {
      mUIContainer.uiScreen.removeMovieClip();
   }
   static function sequenceInvalidEvent(e)
   {
      delete mGameContainer.onEnterFrame;
      _global.setTimeout(Delegate.create(SpinLock,doLose),2000);
   }
   static function sequenceValidEvent(e)
   {
      delete mGameContainer.onEnterFrame;
      _global.setTimeout(Delegate.create(SpinLock,doWin),2000);
   }
   static function doLose()
   {
      mBaseScope.camera.scene.loseLock();
   }
   static function doWin()
   {
      mBaseScope.camera.scene.winLock();
   }
}
