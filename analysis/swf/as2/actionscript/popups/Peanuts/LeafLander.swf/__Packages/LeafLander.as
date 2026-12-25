class LeafLander
{
   static var mBackground;
   static var mBaseScope;
   static var mForeground;
   static var mGameContainer;
   static var mLeafManager;
   static var mLeavesFallenDisplay;
   static var mMouseFollow;
   static var mPlayerContainer;
   static var mScope;
   static var mUIContainer;
   static var mVirtualCamera;
   static var STAGE_WIDTH = 640;
   static var STAGE_HEIGHT = 480;
   static var PLAYER_INIT_X = 2300;
   static var PLAYER_INIT_Y = 470;
   static var PLAYER_ACCELERATION = 1;
   static var PLAYER_MAX_VELOCITY = 12;
   static var PLAYER_MIN_VELOCITY = 0.1;
   static var PLAYER_VELOCITY_DEGRADE = 0.25;
   static var PLAY_MOVEMENT_SCALE_RANGE = 250;
   static var PLAYER_SCALE = 10;
   static var LEAVES_TO_WIN = 5;
   static var WALK_SPEED = 2;
   static var mBlowing = false;
   static var mWalking = false;
   static var mLeavesLanded = 0;
   function LeafLander()
   {
   }
   static function init(scope, baseScope)
   {
      mScope = scope;
      mBaseScope = baseScope;
      mGameContainer = mScope.createEmptyMovieClip("gameContainer",mScope.getNextHighestDepth());
      mUIContainer = mScope.createEmptyMovieClip("uiContainer",mScope.getNextHighestDepth());
      mBackground = mGameContainer.attachMovie("background","background",mGameContainer.getNextHighestDepth());
      mBackground.cacheAsBitmap = true;
      mLeavesFallenDisplay = mUIContainer.attachMovie("leavesFallenDisplay","leavesFallenDisplay",mUIContainer.getNextHighestDepth());
      mLeavesFallenDisplay._x = STAGE_WIDTH - mLeavesFallenDisplay._width;
      updateLeavesFallenDisplay(0);
      mForeground = mGameContainer.attachMovie("foreground","foreground",mGameContainer.getNextHighestDepth());
      mForeground.art.cacheAsBitmap = true;
      mPlayerContainer = mGameContainer.attachMovie("snoopy","snoopy",mGameContainer.getNextHighestDepth(),{_xscale:PLAYER_SCALE,_yscale:PLAYER_SCALE,_x:PLAYER_INIT_X,_y:PLAYER_INIT_Y});
      mLeafManager = new LeafManager(mGameContainer);
      mLeafManager.setLeafLandingTarget(mForeground.landingTarget);
      mLeafManager.addEventListener("AllLeavesFallen",Delegate.create(LeafLander,allLeavesFallenEvent));
      mLeafManager.addEventListener("LeafLanded",Delegate.create(LeafLander,leafLandedEvent));
      mLeafManager.addEventListener("Blow",Delegate.create(LeafLander,blowEvent));
      mLeafManager.addEventListener("StopBlow",Delegate.create(LeafLander,stopBlowEvent));
      addLeaves();
      setArrow();
      start();
      mVirtualCamera = new fx.VirtualCamera(mGameContainer,STAGE_WIDTH,STAGE_HEIGHT,0,0,STAGE_WIDTH * 4,STAGE_HEIGHT);
      mVirtualCamera.setTarget(mPlayerContainer);
      mVirtualCamera.addPlane(mBackground,0.5);
      mMouseFollow = new MouseFollow(mGameContainer,mPlayerContainer);
      mMouseFollow.lockAxis(false,true);
      mMouseFollow.setDeadZone(mPlayerContainer._width * 0.75);
      mMouseFollow.setMaxVelocity(PLAYER_MAX_VELOCITY);
      mMouseFollow.setMinVelocity(PLAYER_MIN_VELOCITY);
      mMouseFollow.setAcceleration(PLAYER_ACCELERATION);
      mMouseFollow.setFriction(PLAYER_VELOCITY_DEGRADE);
      mMouseFollow.setScaleRadius(PLAY_MOVEMENT_SCALE_RANGE);
      mMouseFollow.buildVelocity();
   }
   static function destroy()
   {
      mLeafManager.removeEventListener("AllLeavesFallen",allLeavesFallenEvent);
      mLeafManager.removeEventListener("LeafLanded",leafLandedEvent);
      mLeafManager.removeEventListener("Blow",blowEvent);
      mLeafManager.removeEventListener("StopBlow",stopBlowEvent);
      mLeavesLanded = 0;
      delete mGameContainer.onEnterFrame;
      mLeafManager.destroy();
      mLeafManager = null;
      mVirtualCamera.destroy();
      mGameContainer = null;
      mBlowing = false;
      mWalking = false;
      mPlayerContainer = null;
      mLeavesFallenDisplay = null;
      mBackground = null;
      mForeground = null;
      mUIContainer = null;
      mMouseFollow.destroy();
      mMouseFollow = null;
   }
   static function setHand()
   {
      mBaseScope.useArrow();
   }
   static function setArrow()
   {
      mBaseScope.pointer.gotoAndStop("arrow");
   }
   static function addLeaves()
   {
      var _loc3_ = utils.SceneUtils.getElementsInContainer(mForeground,"leaf","movieclip");
      var _loc2_;
      var _loc1_ = 0;
      while(_loc1_ < _loc3_.length)
      {
         _loc2_ = _loc3_[_loc1_];
         mLeafManager.add(new flash.geom.Point(_loc2_._x,_loc2_._y),_loc2_);
         _loc1_ = _loc1_ + 1;
      }
   }
   static function enterFrameEvent()
   {
      mLeafManager.update(mPlayerContainer._x,mPlayerContainer._y);
      mMouseFollow.update();
      mVirtualCamera.update();
      var _loc3_ = mMouseFollow.getVelocity();
      var _loc2_ = false;
      if(Math.abs(_loc3_.x) > WALK_SPEED)
      {
         if(!mWalking)
         {
            mWalking = true;
            mPlayerContainer.gotoAndPlay("walk");
            _loc2_ = true;
         }
      }
      else if(mWalking)
      {
         mWalking = false;
         mPlayerContainer.gotoAndStop("sit");
         _loc2_ = true;
      }
      var _loc4_ = Math.abs(mGameContainer._xmouse - mPlayerContainer._x);
      if(_loc4_ > mPlayerContainer._width * 0.25)
      {
         if(mPlayerContainer._x > mGameContainer._xmouse && mPlayerContainer._xscale < 0)
         {
            mPlayerContainer._xscale = PLAYER_SCALE;
            _loc2_ = true;
         }
         else if(mPlayerContainer._x < mGameContainer._xmouse && mPlayerContainer._xscale > 0)
         {
            mPlayerContainer._xscale = - PLAYER_SCALE;
            _loc2_ = true;
         }
      }
      if(_loc2_)
      {
         if(mBlowing)
         {
            _global.setTimeout(Delegate.create(LeafLander,delayedBlow),100);
         }
         else
         {
            _global.setTimeout(Delegate.create(LeafLander,delayedStopBlow),100);
         }
      }
   }
   static function start()
   {
      mLeafManager.start();
      mGameContainer.onEnterFrame = Delegate.create(LeafLander,enterFrameEvent);
   }
   static function reStart()
   {
      removeScreen();
      mLeavesLanded = 0;
      mLeafManager.clear();
      start();
   }
   static function showScreen(screen)
   {
      var _loc1_ = mUIContainer.attachMovie(screen,"uiScreen",mUIContainer.getNextHighestDepth());
      switch(screen)
      {
         case "start":
            _loc1_.start.onRelease = Delegate.create(LeafLander,start);
            break;
         case "win":
            _loc1_.start.onRelease = Delegate.create(LeafLander,reStart);
            break;
         case "lose":
            _loc1_.start.onRelease = Delegate.create(LeafLander,reStart);
         default:
            return;
      }
   }
   static function removeScreen()
   {
      mUIContainer.uiScreen.removeMovieClip();
   }
   static function leafLandedEvent(event)
   {
      trace("LEAF LANDED : " + mLeavesLanded);
      mLeavesLanded++;
      mLeafManager.increaseMaxFallingLeaves();
      updateLeavesFallenDisplay(mLeavesLanded);
   }
   static function updateLeavesFallenDisplay(total)
   {
      mLeavesFallenDisplay.total.text = total + "/" + 5;
      if(total >= LEAVES_TO_WIN)
      {
         gameWin();
      }
   }
   static function allLeavesFallenEvent(event)
   {
   }
   static function blowEvent(event)
   {
      mPlayerContainer.head.gotoAndPlay("blow");
      mBlowing = true;
   }
   static function stopBlowEvent(event)
   {
      mPlayerContainer.head.gotoAndStop("ready");
      mBlowing = false;
   }
   static function delayedBlow()
   {
      if(mBlowing)
      {
         blowEvent();
      }
   }
   static function delayedStopBlow()
   {
      if(!mBlowing)
      {
         stopBlowEvent();
      }
   }
   static function gameWin()
   {
      trace("GAME WIN!");
      _global.setTimeout(Delegate.create(LeafLander,endGame,true),1500);
   }
   static function endGame(win)
   {
      destroy();
      mBaseScope.camera.scene.winLeafLander();
      mScope = null;
      mBaseScope = null;
   }
}
