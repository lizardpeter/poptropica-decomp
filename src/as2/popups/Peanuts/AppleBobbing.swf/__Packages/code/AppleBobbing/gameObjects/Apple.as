class code.AppleBobbing.gameObjects.Apple
{
   static var _LIBRARY_ID_APPLE = "Apple";
   static var _LIBRARY_ID_SINKING_APPLE = "SinkingApple";
   static var _LIBRARY_ID_RISING_APPLE = "RisingApple";
   static var _APPLE_TRAVEL_RADIUS = 35;
   static var _CIRCLE_PATH_RADIUS = 125;
   static var _APPLE_ROTATION_SPEED = 0.25;
   static var _APPLE_BOB_COVER_RADIUS = 25;
   static var _APPLE_ABOVE_WATER_DELAY_MINIMUM = 30;
   static var _APPLE_ABOVE_WATER_DELAY_MAXIMUM = 30;
   static var _APPLE_BELOW_WATER_DELAY_MINIMUM = 30;
   static var _APPLE_BELOW_WATER_DELAY_MAXIMUM = 90;
   function Apple(parentContainer, startingPoint, startingAngle, appleIndex) /*: 6 4 3 5 2 */
   {
      this._container = parentContainer.createEmptyMovieClip("appleContainerMC_" + appleIndex, parentContainer.getNextHighestDepth());
      this._appleBasePosition = new flash.geom.Point(startingPoint.x, startingPoint.y);
      this._startingAppleAngle = startingAngle;
      this._appleMovieClipHolder = this._container.createEmptyMovieClip("appleHolderMC_" + appleIndex, this._container.getNextHighestDepth());
      this._appleMovieClip = this._appleMovieClipHolder.attachMovie(code.AppleBobbing.gameObjects.Apple._LIBRARY_ID_APPLE, "appleMC_" + appleIndex, this._appleMovieClipHolder.getNextHighestDepth());
      this._sinkingAppleMovieClipHolder = this._container.createEmptyMovieClip("sinkingAppleHolderMC_" + appleIndex, this._container.getNextHighestDepth());
      this._sinkingAppleMovieClip = this._sinkingAppleMovieClipHolder.attachMovie(code.AppleBobbing.gameObjects.Apple._LIBRARY_ID_SINKING_APPLE, "sinkingAppleMC_" + appleIndex, this._sinkingAppleMovieClipHolder.getNextHighestDepth());
      this._risingAppleMovieClipHolder = this._container.createEmptyMovieClip("risingAppleHolderMC_" + appleIndex, this._container.getNextHighestDepth());
      this._risingAppleMovieClip = this._risingAppleMovieClipHolder.attachMovie(code.AppleBobbing.gameObjects.Apple._LIBRARY_ID_RISING_APPLE, "risingAppleMC_" + appleIndex, this._risingAppleMovieClipHolder.getNextHighestDepth());
      this._appleBobCoverMovieClip = this._container.createEmptyMovieClip("appleBobCoverHolderMC_" + appleIndex, this._container.getNextHighestDepth());
      code.AppleBobbing.utils.ShapeDrawer.drawCircle(this._appleBobCoverMovieClip, code.AppleBobbing.gameObjects.Apple._APPLE_BOB_COVER_RADIUS, 0, 100, 1, 13421772, 100);
      this._appleBobCoverMovieClip._visible = false;
      this.reset();
   }
   function reset()
   {
      this._sinkingAppleMovieClipHolder._visible = false;
      this._sinkingAppleMovieClip.gotoAndStop(1);
      this._risingAppleMovieClipHolder._visible = false;
      this._risingAppleMovieClip.gotoAndStop(1);
      this._appleMovieClipHolder._visible = true;
      this._appleMovieClip.gotoAndPlay(1);
      this._isActive = true;
      this._isSubmerged = false;
      this._currentAppleAngle = this._startingAppleAngle;
      this._appleOffset = new flash.geom.Point(0, 0);
      this._movesLeft = 0;
      this._moveDirection = 1;
      this.updateLocation();
      this._bobPause = code.AppleBobbing.utils.RandomGenerator.randomInteger(1, code.AppleBobbing.gameObjects.Apple._APPLE_ABOVE_WATER_DELAY_MAXIMUM);
   }
   function get isActive()
   {
      return this._isActive;
   }
   function getLocation()
   {
      return new flash.geom.Point(this._container._x, this._container._y);
   }
   function checkPoint(targetPoint)
   {
      if(this._isSubmerged && !this._risingAppleMovieClipHolder._visible)
      {
         return false;
      }
      if(Math.pow(targetPoint.x - this._container._x, 2) + Math.pow(targetPoint.y - this._container._y, 2) <= Math.pow(code.AppleBobbing.gameObjects.Apple._APPLE_BOB_COVER_RADIUS, 2))
      {
         this.clear();
         return true;
      }
      return false;
   }
   function updateLocation()
   {
      this._container._x = this._appleBasePosition.x + code.AppleBobbing.gameObjects.Apple._CIRCLE_PATH_RADIUS * Math.cos(this._currentAppleAngle * 0.017453292519943295);
      this._container._y = this._appleBasePosition.y + code.AppleBobbing.gameObjects.Apple._CIRCLE_PATH_RADIUS * Math.sin(this._currentAppleAngle * 0.017453292519943295);
   }
   function move()
   {
      if(this._isActive)
      {
         this.bob();
         if(this._risingAppleMovieClipHolder._visible || this._sinkingAppleMovieClipHolder._visible)
         {
            return;
         }
      }
      this._currentAppleAngle += code.AppleBobbing.gameObjects.Apple._APPLE_ROTATION_SPEED;
      if(this._currentAppleAngle >= 360)
      {
         this._currentAppleAngle -= 360;
      }
      this.updateLocation();
   }
   function bob()
   {
      if(this._bobPause > 0)
      {
         this._bobPause--;
      }
      else if(this._isSubmerged)
      {
         if(this._risingAppleMovieClip._currentframe == this._risingAppleMovieClip._totalframes)
         {
            this._appleMovieClipHolder._visible = true;
            this._appleMovieClip.gotoAndPlay(1);
            this._risingAppleMovieClipHolder._visible = false;
            this._risingAppleMovieClip.gotoAndStop(1);
            this._isSubmerged = false;
            this._bobPause = code.AppleBobbing.utils.RandomGenerator.randomInteger(code.AppleBobbing.gameObjects.Apple._APPLE_ABOVE_WATER_DELAY_MINIMUM, code.AppleBobbing.gameObjects.Apple._APPLE_ABOVE_WATER_DELAY_MAXIMUM);
         }
         else if(!this._risingAppleMovieClipHolder._visible)
         {
            this._risingAppleMovieClipHolder._visible = true;
            this._risingAppleMovieClip.play();
         }
      }
      else if(this._sinkingAppleMovieClip._currentframe == this._sinkingAppleMovieClip._totalframes)
      {
         this._sinkingAppleMovieClipHolder._visible = false;
         this._sinkingAppleMovieClip.gotoAndStop(1);
         this._isSubmerged = true;
         this._bobPause = code.AppleBobbing.utils.RandomGenerator.randomInteger(code.AppleBobbing.gameObjects.Apple._APPLE_BELOW_WATER_DELAY_MINIMUM, code.AppleBobbing.gameObjects.Apple._APPLE_BELOW_WATER_DELAY_MAXIMUM);
      }
      else if(!this._sinkingAppleMovieClipHolder._visible)
      {
         this._appleMovieClipHolder._visible = false;
         this._sinkingAppleMovieClipHolder._visible = true;
         this._sinkingAppleMovieClip.play();
      }
   }
   function clear()
   {
      if(!this._appleMovieClipHolder._visible)
      {
         this._sinkingAppleMovieClipHolder._visible = this._risingAppleMovieClipHolder._visible = false;
      }
      else
      {
         this._appleMovieClipHolder._visible = false;
      }
      this._isActive = false;
   }
}
