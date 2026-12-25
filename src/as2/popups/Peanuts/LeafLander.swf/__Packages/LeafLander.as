class LeafLander
{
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
   static function init(scope, baseScope) /*: 7 6 5 */
   {
      LeafLander.mScope = scope;
      LeafLander.mBaseScope = baseScope;
      LeafLander.mGameContainer = LeafLander.mScope.createEmptyMovieClip("gameContainer", LeafLander.mScope.getNextHighestDepth());
      LeafLander.mUIContainer = LeafLander.mScope.createEmptyMovieClip("uiContainer", LeafLander.mScope.getNextHighestDepth());
      LeafLander.mBackground = LeafLander.mGameContainer.attachMovie("background", "background", LeafLander.mGameContainer.getNextHighestDepth());
      LeafLander.mBackground.cacheAsBitmap = true;
      LeafLander.mLeavesFallenDisplay = LeafLander.mUIContainer.attachMovie("leavesFallenDisplay", "leavesFallenDisplay", LeafLander.mUIContainer.getNextHighestDepth());
      LeafLander.mLeavesFallenDisplay._x = LeafLander.STAGE_WIDTH - LeafLander.mLeavesFallenDisplay._width;
      LeafLander.updateLeavesFallenDisplay(0);
      LeafLander.mForeground = LeafLander.mGameContainer.attachMovie("foreground", "foreground", LeafLander.mGameContainer.getNextHighestDepth());
      LeafLander.mForeground.art.cacheAsBitmap = true;
      LeafLander.mPlayerContainer = LeafLander.mGameContainer.attachMovie("snoopy", "snoopy", LeafLander.mGameContainer.getNextHighestDepth(), {_xscale: LeafLander.PLAYER_SCALE, _yscale: LeafLander.PLAYER_SCALE, _x: LeafLander.PLAYER_INIT_X, _y: LeafLander.PLAYER_INIT_Y});
      LeafLander.mLeafManager = new LeafManager(LeafLander.mGameContainer);
      LeafLander.mLeafManager.setLeafLandingTarget(LeafLander.mForeground.landingTarget);
      LeafLander.mLeafManager.addEventListener("AllLeavesFallen", Delegate.create(LeafLander, LeafLander.allLeavesFallenEvent));
      LeafLander.mLeafManager.addEventListener("LeafLanded", Delegate.create(LeafLander, LeafLander.leafLandedEvent));
      LeafLander.mLeafManager.addEventListener("Blow", Delegate.create(LeafLander, LeafLander.blowEvent));
      LeafLander.mLeafManager.addEventListener("StopBlow", Delegate.create(LeafLander, LeafLander.stopBlowEvent));
      LeafLander.addLeaves();
      LeafLander.setArrow();
      LeafLander.start();
      LeafLander.mVirtualCamera = new fx.VirtualCamera(LeafLander.mGameContainer, LeafLander.STAGE_WIDTH, LeafLander.STAGE_HEIGHT, 0, 0, LeafLander.STAGE_WIDTH * 4, LeafLander.STAGE_HEIGHT);
      LeafLander.mVirtualCamera.setTarget(LeafLander.mPlayerContainer);
      LeafLander.mVirtualCamera.addPlane(LeafLander.mBackground, 0.5);
      LeafLander.mMouseFollow = new MouseFollow(LeafLander.mGameContainer, LeafLander.mPlayerContainer);
      LeafLander.mMouseFollow.lockAxis(false, true);
      LeafLander.mMouseFollow.setDeadZone(LeafLander.mPlayerContainer._width * 0.75);
      LeafLander.mMouseFollow.setMaxVelocity(LeafLander.PLAYER_MAX_VELOCITY);
      LeafLander.mMouseFollow.setMinVelocity(LeafLander.PLAYER_MIN_VELOCITY);
      LeafLander.mMouseFollow.setAcceleration(LeafLander.PLAYER_ACCELERATION);
      LeafLander.mMouseFollow.setFriction(LeafLander.PLAYER_VELOCITY_DEGRADE);
      LeafLander.mMouseFollow.setScaleRadius(LeafLander.PLAY_MOVEMENT_SCALE_RANGE);
      LeafLander.mMouseFollow.buildVelocity();
   }
   static function destroy()
   {
      LeafLander.mLeafManager.removeEventListener("AllLeavesFallen", LeafLander.allLeavesFallenEvent);
      LeafLander.mLeafManager.removeEventListener("LeafLanded", LeafLander.leafLandedEvent);
      LeafLander.mLeafManager.removeEventListener("Blow", LeafLander.blowEvent);
      LeafLander.mLeafManager.removeEventListener("StopBlow", LeafLander.stopBlowEvent);
      LeafLander.mLeavesLanded = 0;
      delete LeafLander.mGameContainer.onEnterFrame;
      LeafLander.mLeafManager.destroy();
      LeafLander.mLeafManager = null;
      LeafLander.mVirtualCamera.destroy();
      LeafLander.mGameContainer = null;
      LeafLander.mBlowing = false;
      LeafLander.mWalking = false;
      LeafLander.mPlayerContainer = null;
      LeafLander.mLeavesFallenDisplay = null;
      LeafLander.mBackground = null;
      LeafLander.mForeground = null;
      LeafLander.mUIContainer = null;
      LeafLander.mMouseFollow.destroy();
      LeafLander.mMouseFollow = null;
   }
   static function setHand()
   {
      LeafLander.mBaseScope.useArrow();
   }
   static function setArrow()
   {
      LeafLander.mBaseScope.pointer.gotoAndStop("arrow");
   }
   static function addLeaves()
   {
      var _loc3_ = utils.SceneUtils.getElementsInContainer(LeafLander.mForeground, "leaf", "movieclip");
      var _loc2_ = undefined;
      for(var _loc1_ = 0; _loc1_ < _loc3_.length; _loc1_++)
      {
         _loc2_ = _loc3_[_loc1_];
         LeafLander.mLeafManager.add(new flash.geom.Point(_loc2_._x, _loc2_._y), _loc2_);
      }
   }
   static function enterFrameEvent()
   {
      LeafLander.mLeafManager.update(LeafLander.mPlayerContainer._x, LeafLander.mPlayerContainer._y);
      LeafLander.mMouseFollow.update();
      LeafLander.mVirtualCamera.update();
      var _loc3_ = LeafLander.mMouseFollow.getVelocity();
      var _loc2_ = false;
      if(Math.abs(_loc3_.x) > LeafLander.WALK_SPEED)
      {
         if(!LeafLander.mWalking)
         {
            LeafLander.mWalking = true;
            LeafLander.mPlayerContainer.gotoAndPlay("walk");
            _loc2_ = true;
         }
      }
      else if(LeafLander.mWalking)
      {
         LeafLander.mWalking = false;
         LeafLander.mPlayerContainer.gotoAndStop("sit");
         _loc2_ = true;
      }
      var _loc4_ = Math.abs(LeafLander.mGameContainer._xmouse - LeafLander.mPlayerContainer._x);
      if(_loc4_ > LeafLander.mPlayerContainer._width * 0.25)
      {
         if(LeafLander.mPlayerContainer._x > LeafLander.mGameContainer._xmouse && LeafLander.mPlayerContainer._xscale < 0)
         {
            LeafLander.mPlayerContainer._xscale = LeafLander.PLAYER_SCALE;
            _loc2_ = true;
         }
         else if(LeafLander.mPlayerContainer._x < LeafLander.mGameContainer._xmouse && LeafLander.mPlayerContainer._xscale > 0)
         {
            LeafLander.mPlayerContainer._xscale = -LeafLander.PLAYER_SCALE;
            _loc2_ = true;
         }
      }
      if(_loc2_)
      {
         if(LeafLander.mBlowing)
         {
            _global.setTimeout(Delegate.create(LeafLander, LeafLander.delayedBlow), 100);
         }
         else
         {
            _global.setTimeout(Delegate.create(LeafLander, LeafLander.delayedStopBlow), 100);
         }
      }
   }
   static function start()
   {
      LeafLander.mLeafManager.start();
      LeafLander.mGameContainer.onEnterFrame = Delegate.create(LeafLander, LeafLander.enterFrameEvent);
   }
   static function reStart()
   {
      LeafLander.removeScreen();
      LeafLander.mLeavesLanded = 0;
      LeafLander.mLeafManager.clear();
      LeafLander.start();
   }
   static function showScreen(screen)
   {
      var _loc1_ = LeafLander.mUIContainer.attachMovie(screen, "uiScreen", LeafLander.mUIContainer.getNextHighestDepth());
      switch(screen)
      {
         case "start":
            _loc1_.start.onRelease = Delegate.create(LeafLander, LeafLander.start);
            break;
         case "win":
            _loc1_.start.onRelease = Delegate.create(LeafLander, LeafLander.reStart);
            break;
         case "lose":
            _loc1_.start.onRelease = Delegate.create(LeafLander, LeafLander.reStart);
            break;
      }
   }
   static function removeScreen()
   {
      LeafLander.mUIContainer.uiScreen.removeMovieClip();
   }
   static function leafLandedEvent(event)
   {
      trace("LEAF LANDED : " + LeafLander.mLeavesLanded);
      LeafLander.mLeavesLanded++;
      LeafLander.mLeafManager.increaseMaxFallingLeaves();
      LeafLander.updateLeavesFallenDisplay(LeafLander.mLeavesLanded);
   }
   static function updateLeavesFallenDisplay(total)
   {
      LeafLander.mLeavesFallenDisplay.total.text = total + "/" + 5;
      if(total >= LeafLander.LEAVES_TO_WIN)
      {
         LeafLander.gameWin();
      }
   }
   static function allLeavesFallenEvent(event)
   {
   }
   static function blowEvent(event)
   {
      LeafLander.mPlayerContainer.head.gotoAndPlay("blow");
      LeafLander.mBlowing = true;
   }
   static function stopBlowEvent(event)
   {
      LeafLander.mPlayerContainer.head.gotoAndStop("ready");
      LeafLander.mBlowing = false;
   }
   static function delayedBlow()
   {
      if(LeafLander.mBlowing)
      {
         LeafLander.blowEvent();
      }
   }
   static function delayedStopBlow()
   {
      if(!LeafLander.mBlowing)
      {
         LeafLander.stopBlowEvent();
      }
   }
   static function gameWin()
   {
      trace("GAME WIN!");
      _global.setTimeout(Delegate.create(LeafLander, LeafLander.endGame, true), 1500);
   }
   static function endGame(win)
   {
      LeafLander.destroy();
      LeafLander.mBaseScope.camera.scene.winLeafLander();
      LeafLander.mScope = null;
      LeafLander.mBaseScope = null;
   }
}
