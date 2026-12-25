class code.AppleBobbing.gameObjects.StrikeTally
{
   static var _LIBRARY_ID_STRIKE = "Strike";
   static var _STRIKE_WIDTH = 98.1;
   static var _STRIKE_HEIGHT = 124.1;
   static var _STRIKE_PADDING = 27.9;
   static var _STRIKE_FULL_ALPHA = 100;
   static var _STRIKE_DIM_ALPHA = 25;
   static var _DISPLAY_TIME = 30;
   function StrikeTally(parentContainer, id, numberOfStrikes, locationX, locationY) /*: 10 6 3 9 8 7 */
   {
      this._container = parentContainer.createEmptyMovieClip("strikeTallyContainerMC_" + id, parentContainer.getNextHighestDepth());
      this._container._x = locationX;
      this._container._y = locationY;
      this._numberOfStrikes = numberOfStrikes;
      this._strikeMovieClips = new Array(this._numberOfStrikes);
      var _loc5_ = this._numberOfStrikes * code.AppleBobbing.gameObjects.StrikeTally._STRIKE_WIDTH + (this._numberOfStrikes - 1) * code.AppleBobbing.gameObjects.StrikeTally._STRIKE_PADDING;
      var _loc4_ = 0 - _loc5_ / 2;
      for(var _loc2_ = 0; _loc2_ < this._strikeMovieClips.length; _loc2_++)
      {
         this._strikeMovieClips[_loc2_] = this._container.createEmptyMovieClip("strikeHolderMC_" + id + "_" + _loc2_, this._container.getNextHighestDepth());
         this._strikeMovieClips[_loc2_].attachMovie(code.AppleBobbing.gameObjects.StrikeTally._LIBRARY_ID_STRIKE, "strikeMC_" + id + "_" + _loc2_, this._strikeMovieClips[_loc2_].getNextHighestDepth());
         this._strikeMovieClips[_loc2_]._x = _loc4_ + _loc2_ * (code.AppleBobbing.gameObjects.StrikeTally._STRIKE_WIDTH + code.AppleBobbing.gameObjects.StrikeTally._STRIKE_PADDING);
         this._strikeMovieClips[_loc2_]._visible = false;
         this._strikeMovieClips[_loc2_]._alpha = code.AppleBobbing.gameObjects.StrikeTally._STRIKE_DIM_ALPHA;
      }
      this._numberOfMisses = 0;
      this._isDisplayed = false;
   }
   function increment()
   {
      this._strikeMovieClips[this._numberOfMisses]._alpha = code.AppleBobbing.gameObjects.StrikeTally._STRIKE_FULL_ALPHA;
      this._numberOfMisses++;
      for(var _loc2_ = 0; _loc2_ < this._strikeMovieClips.length; _loc2_++)
      {
         this._strikeMovieClips[_loc2_]._visible = true;
      }
      this._isDisplayed = true;
      this._displayCounter = 0;
      delete this._container.onEnterFrame;
      this._container.onEnterFrame = mx.utils.Delegate.create(this, this.displayCheck);
   }
   function displayCheck()
   {
      if(this._displayCounter >= code.AppleBobbing.gameObjects.StrikeTally._DISPLAY_TIME)
      {
         delete this._container.onEnterFrame;
         for(_loc2_ = 0; _loc2_ < this._strikeMovieClips.length; _loc2_++)
         {
            this._strikeMovieClips[_loc2_]._visible = false;
         }
         this._isDisplayed = false;
      }
      else
      {
         this._displayCounter++;
      }
   }
   function clear()
   {
      for(var _loc2_ = 0; _loc2_ < this._strikeMovieClips.length; _loc2_++)
      {
         this._strikeMovieClips[_loc2_]._visible = false;
         this._strikeMovieClips[_loc2_]._alpha = code.AppleBobbing.gameObjects.StrikeTally._STRIKE_DIM_ALPHA;
      }
      this._numberOfMisses = 0;
   }
   function outOfMisses()
   {
      return this._numberOfStrikes == this._numberOfMisses;
   }
   function get isDisplayed()
   {
      return this._isDisplayed;
   }
}
