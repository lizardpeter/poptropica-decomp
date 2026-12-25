class code.AppleBobbing.Launcher
{
   static var _BACKGROUND_LOCATION = new flash.geom.Point(0, 0);
   static var _APPLE_TALLY_LOCATION = new flash.geom.Point(32.5, 23);
   static var _TUB_CENTER = new flash.geom.Point(383.825, 239.325);
   static var _TUB_RADIUS = 225;
   static var _NUMBER_OF_APPLES = 6;
   static var _NUMBER_OF_STRIKES_ALLOWED = 3;
   function Launcher(container)
   {
      _root.pointer._visible = false;
      var _loc3_ = undefined;
      this._gameOver = false;
      this._resultCounter = 0;
      this._gameContainer = container;
      this._background = this._gameContainer.createEmptyMovieClip("backgroundHolderMC", this._gameContainer.getNextHighestDepth());
      this._background.attachMovie("Background", "backgroundMC", this._background.getNextHighestDepth());
      this._background._x = code.AppleBobbing.Launcher._BACKGROUND_LOCATION.x;
      this._background._y = code.AppleBobbing.Launcher._BACKGROUND_LOCATION.y;
      this._appleTally = new code.AppleBobbing.gameObjects.AppleTally(this._gameContainer, 1, code.AppleBobbing.Launcher._NUMBER_OF_APPLES, code.AppleBobbing.Launcher._APPLE_TALLY_LOCATION);
      this._applesContainer = this._gameContainer.createEmptyMovieClip("applesContainerMC", this._gameContainer.getNextHighestDepth());
      this._apples = new Array(code.AppleBobbing.Launcher._NUMBER_OF_APPLES);
      for(_loc3_ = 0; _loc3_ < this._apples.length; _loc3_++)
      {
         this._apples[_loc3_] = new code.AppleBobbing.gameObjects.Apple(this._applesContainer, code.AppleBobbing.Launcher._TUB_CENTER, _loc3_ * 360 / code.AppleBobbing.Launcher._NUMBER_OF_APPLES, _loc3_);
      }
      this._splash = new code.AppleBobbing.gameObjects.Splash(this._gameContainer, 1);
      this._strikeTally = new code.AppleBobbing.gameObjects.StrikeTally(this._gameContainer, 1, code.AppleBobbing.Launcher._NUMBER_OF_STRIKES_ALLOWED, code.AppleBobbing.Launcher._TUB_CENTER.x, code.AppleBobbing.Launcher._TUB_CENTER.y);
      this._crosshair = new code.AppleBobbing.gameObjects.Crosshair(this._gameContainer, 0);
      this._mouseCaptureClip = this._gameContainer.createEmptyMovieClip("_mouseCaptureMC", this._gameContainer.getNextHighestDepth());
      code.AppleBobbing.utils.ShapeDrawer.drawCircle(this._mouseCaptureClip, code.AppleBobbing.Launcher._TUB_RADIUS, 16711680, 0, 5, 16711680, 0);
      this._mouseCaptureClip._x = code.AppleBobbing.Launcher._TUB_CENTER.x;
      this._mouseCaptureClip._y = code.AppleBobbing.Launcher._TUB_CENTER.y;
      Mouse.hide();
      this._gameContainer.onEnterFrame = mx.utils.Delegate.create(this, this.updateGame);
      this._gameContainer.onMouseMove = mx.utils.Delegate.create(this, this.updateCrosshair);
      this._mouseCaptureClip.onPress = mx.utils.Delegate.create(this, this.processClick);
   }
   function updateGame()
   {
      if(this._gameOver)
      {
         if(this._playerWon && !this._appleTally.animationsRemain())
         {
            _root.camera.scene.winAppleBobbing();
         }
         else if(this._playerLost && !this._strikeTally.__get__isDisplayed())
         {
            _root.camera.scene.loseAppleBobbing();
         }
         return;
      }
      for(var _loc3_ = 0; _loc3_ < code.AppleBobbing.Launcher._NUMBER_OF_APPLES; _loc3_++)
      {
         this._apples[_loc3_].move();
      }
      if(!this._crosshair.isVisible() && !this._strikeTally.__get__isDisplayed())
      {
         this._crosshair.show();
      }
   }
   function updateCrosshair()
   {
      this._crosshair.updateBasePosition(new flash.geom.Point(this._gameContainer._xmouse, this._gameContainer._ymouse));
   }
   function processClick()
   {
      if(this._gameOver)
      {
         return;
      }
      if(!this._crosshair.isVisible())
      {
         return;
      }
      var _loc3_ = false;
      var _loc4_ = false;
      for(var _loc2_ = 0; _loc2_ < code.AppleBobbing.Launcher._NUMBER_OF_APPLES; _loc2_++)
      {
         if(this._apples[_loc2_].isActive)
         {
            if(this._apples[_loc2_].checkPoint(this._crosshair.getLocation()))
            {
               _loc3_ = true;
               this._appleTally.increment(this._apples[_loc2_].getLocation());
            }
            else
            {
               _loc4_ = true;
            }
         }
      }
      this._splash.playSmall(this._crosshair.getLocation());
      this._crosshair.hide();
      if(!_loc3_)
      {
         this._strikeTally.increment();
         if(this._strikeTally.outOfMisses())
         {
            this._gameOver = this._playerLost = true;
            for(_loc2_ = 0; _loc2_ < code.AppleBobbing.Launcher._NUMBER_OF_APPLES; _loc2_++)
            {
               this._apples[_loc2_].clear();
            }
         }
      }
      if(!_loc4_)
      {
         this._gameOver = this._playerWon = true;
      }
   }
}
