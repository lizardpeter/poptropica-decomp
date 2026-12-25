class code.AppleBobbing.gameObjects.Splash
{
   var _container;
   var _isSplashing;
   var _splashLargeMovieClip;
   var _splashLargeMovieClipHolder;
   var _splashSmallMovieClip;
   var _splashSmallMovieClipHolder;
   static var _LIBRARY_ID_SPLASH_LARGE = "SplashLarge";
   static var _LIBRARY_ID_SPLASH_SMALL = "SplashSmall";
   function Splash(parentContainer, id)
   {
      this._container = parentContainer.createEmptyMovieClip("splashContainerMC_" + id,parentContainer.getNextHighestDepth());
      this._splashLargeMovieClipHolder = this._container.createEmptyMovieClip("splashLargeHolderMC_" + id,this._container.getNextHighestDepth());
      this._splashLargeMovieClipHolder._visible = false;
      this._splashLargeMovieClip = this._splashLargeMovieClipHolder.attachMovie(_LIBRARY_ID_SPLASH_LARGE,"splashLargeMC_" + id,this._splashLargeMovieClipHolder.getNextHighestDepth());
      this._splashLargeMovieClip.gotoAndStop(1);
      this._splashSmallMovieClipHolder = this._container.createEmptyMovieClip("splashSmallHolderMC_" + id,this._container.getNextHighestDepth());
      this._splashSmallMovieClipHolder._visible = false;
      this._splashSmallMovieClip = this._splashSmallMovieClipHolder.attachMovie(_LIBRARY_ID_SPLASH_SMALL,"splashSmallMC_" + id,this._splashSmallMovieClipHolder.getNextHighestDepth());
      this._splashSmallMovieClip.gotoAndStop(1);
   }
   function get isSplashing()
   {
      return this._isSplashing;
   }
   function playLarge(splashOrigin)
   {
      if(this._isSplashing)
      {
         return undefined;
      }
      this._isSplashing = true;
      this._container._x = splashOrigin.x;
      this._container._y = splashOrigin.y;
      this._splashLargeMovieClipHolder._visible = true;
      this._splashLargeMovieClip.gotoAndPlay(1);
      this._container.onEnterFrame = mx.utils.Delegate.create(this,this.updateSplashStatus);
   }
   function playSmall(splashOrigin)
   {
      if(this._isSplashing)
      {
         return undefined;
      }
      this._isSplashing = true;
      this._container._x = splashOrigin.x;
      this._container._y = splashOrigin.y;
      this._splashSmallMovieClipHolder._visible = true;
      this._splashSmallMovieClip.gotoAndPlay(1);
      this._container.onEnterFrame = mx.utils.Delegate.create(this,this.updateSplashStatus);
   }
   function stop()
   {
      if(this._splashLargeMovieClipHolder._visible)
      {
         this.stopLarge();
      }
   }
   function updateSplashStatus()
   {
      if(this._splashLargeMovieClipHolder._visible)
      {
         if(this._splashLargeMovieClip._currentframe == this._splashLargeMovieClip._totalframes)
         {
            this.stopLarge();
         }
      }
      else if(this._splashSmallMovieClipHolder._visible)
      {
         if(this._splashSmallMovieClip._currentframe == this._splashSmallMovieClip._totalframes)
         {
            this.stopSmall();
         }
      }
   }
   function stopLarge()
   {
      delete this._container.onEnterFrame;
      this._isSplashing = false;
      this._splashLargeMovieClipHolder._visible = false;
      this._splashLargeMovieClip.gotoAndStop(1);
   }
   function stopSmall()
   {
      delete this._container.onEnterFrame;
      this._isSplashing = false;
      this._splashSmallMovieClipHolder._visible = false;
      this._splashSmallMovieClip.gotoAndStop(1);
   }
}
