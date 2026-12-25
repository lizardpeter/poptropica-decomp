class SpinLock
{
   static var mWheelIndex = 0;
   static var SCREEN_WIDTH = 640;
   static var SCREEN_HEIGHT = 480;
   static var MIN_SCALE = 80;
   static var MAX_SCALE = 400;
   static var MIN_VELOCITY = 4;
   static var MAX_VELOCITY = 6;
   static var MIN_ACCELERATION = 0.5;
   static var MAX_ACCELERATION = 1;
   static var WHEEL_ASSETS = ["wheel0", "wheel1", "wheel2", "wheel3"];
   static var TOTAL_WHEELS = 4;
   static var TOTAL_SEGMENTS = 10;
   function SpinLock()
   {
   }
   static function init(scope, baseScope) /*: 3 2 1 */
   {
      SpinLock.mScope = scope;
      SpinLock.mBaseScope = baseScope;
      SpinLock.mBackgroundContainer = SpinLock.mScope.attachMovie("zones", "background", SpinLock.mScope.getNextHighestDepth());
      SpinLock.mGameContainer = SpinLock.mScope.attachMovie("gameContainer", "gameContainer", SpinLock.mScope.getNextHighestDepth());
      SpinLock.mUIContainer = SpinLock.mScope.createEmptyMovieClip("uiContainer", SpinLock.mScope.getNextHighestDepth());
      WheelManager.init(SpinLock.mGameContainer);
      WheelManager.setTotalSegments(SpinLock.TOTAL_SEGMENTS);
      WheelManager.createLock(SpinLock.TOTAL_WHEELS, new flash.geom.Point(SpinLock.SCREEN_WIDTH * 0.5, SpinLock.SCREEN_HEIGHT * 0.5), SpinLock.MIN_SCALE, SpinLock.MAX_SCALE, SpinLock.MIN_VELOCITY, SpinLock.MAX_VELOCITY, SpinLock.MIN_ACCELERATION, SpinLock.MAX_ACCELERATION, SpinLock.WHEEL_ASSETS);
      WheelManager.addEventListener("sequenceValid", SpinLock.sequenceValidEvent);
      WheelManager.addEventListener("sequenceInvalid", SpinLock.sequenceInvalidEvent);
      WheelManager.addEventListener("UpdateSequence", SpinLock.updateSequenceEvent);
      SpinLock.setArrow();
      SpinLock.start();
   }
   static function updateSequenceEvent(event)
   {
      SpinLock.stopLockDisplay(SpinLock.mWheelIndex, event.segment + 1);
      SpinLock.mWheelIndex++;
      if(SpinLock.mWheelIndex < SpinLock.TOTAL_WHEELS)
      {
         SpinLock.spinLockDisplay(SpinLock.mWheelIndex);
      }
   }
   static function resetLockDisplays()
   {
      for(var _loc1_ = 0; _loc1_ < 4; _loc1_++)
      {
         SpinLock.stopLockDisplay(_loc1_, 1);
      }
   }
   static function spinLockDisplay(id)
   {
      SpinLock.mGameContainer["lock" + id].play();
   }
   static function stopLockDisplay(id, frame)
   {
      SpinLock.mGameContainer["lock" + id].gotoAndStop(frame);
   }
   static function start()
   {
      SpinLock.mWheelIndex = 0;
      SpinLock.resetLockDisplays();
      WheelManager.start();
      SpinLock.mGameContainer.onEnterFrame = Delegate.create(SpinLock, SpinLock.update);
      SpinLock.spinLockDisplay(0);
   }
   static function reStart()
   {
      SpinLock.resetLockDisplays();
      SpinLock.mWheelIndex = 0;
      WheelManager.resetWheelColors();
      WheelManager.resetWheels();
      SpinLock.spinLockDisplay(0);
   }
   static function update()
   {
      WheelManager.update();
   }
   static function setHand()
   {
      SpinLock.mBaseScope.useArrow();
   }
   static function setArrow()
   {
      SpinLock.mBaseScope.pointer.gotoAndStop("arrow");
   }
   static function showScreen(screen)
   {
      var _loc1_ = SpinLock.mUIContainer.attachMovie(screen, "uiScreen", SpinLock.mUIContainer.getNextHighestDepth());
      switch(screen)
      {
         case "start":
            _loc1_.start.onRelease = Delegate.create(SpinLock, SpinLock.start);
            break;
         case "win":
            _loc1_.start.onRelease = Delegate.create(SpinLock, SpinLock.reStart);
            break;
         case "lose":
            _loc1_.start.onRelease = Delegate.create(SpinLock, SpinLock.reStart);
            break;
      }
   }
   static function removeScreen()
   {
      SpinLock.mUIContainer.uiScreen.removeMovieClip();
   }
   static function sequenceInvalidEvent(e)
   {
      delete SpinLock.mGameContainer.onEnterFrame;
      _global.setTimeout(Delegate.create(SpinLock, SpinLock.doLose), 2000);
   }
   static function sequenceValidEvent(e)
   {
      delete SpinLock.mGameContainer.onEnterFrame;
      _global.setTimeout(Delegate.create(SpinLock, SpinLock.doWin), 2000);
   }
   static function doLose()
   {
      SpinLock.mBaseScope.camera.scene.loseLock();
   }
   static function doWin()
   {
      SpinLock.mBaseScope.camera.scene.winLock();
   }
}
