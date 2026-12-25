class code.AppleBobbing.gameObjects.StrikeTally
{
   var _container;
   var _displayCounter;
   var _isDisplayed;
   var _numberOfMisses;
   var _numberOfStrikes;
   var _strikeMovieClips;
   static var _LIBRARY_ID_STRIKE = "Strike";
   static var _STRIKE_WIDTH = 98.1;
   static var _STRIKE_HEIGHT = 124.1;
   static var _STRIKE_PADDING = 27.9;
   static var _STRIKE_FULL_ALPHA = 100;
   static var _STRIKE_DIM_ALPHA = 25;
   static var _DISPLAY_TIME = 30;
   function StrikeTally(parentContainer, id, numberOfStrikes, locationX, locationY)
   {
      this._container = parentContainer.createEmptyMovieClip("strikeTallyContainerMC_" + id,parentContainer.getNextHighestDepth());
      this._container._x = locationX;
      this._container._y = locationY;
      this._numberOfStrikes = numberOfStrikes;
      this._strikeMovieClips = new Array(this._numberOfStrikes);
      var _loc5_ = this._numberOfStrikes * _STRIKE_WIDTH + (this._numberOfStrikes - 1) * _STRIKE_PADDING;
      var _loc4_ = - _loc5_ / 2;
      var _loc2_ = 0;
      while(_loc2_ < this._strikeMovieClips.length)
      {
         this._strikeMovieClips[_loc2_] = this._container.createEmptyMovieClip("strikeHolderMC_" + id + "_" + _loc2_,this._container.getNextHighestDepth());
         this._strikeMovieClips[_loc2_].attachMovie(_LIBRARY_ID_STRIKE,"strikeMC_" + id + "_" + _loc2_,this._strikeMovieClips[_loc2_].getNextHighestDepth());
         this._strikeMovieClips[_loc2_]._x = _loc4_ + _loc2_ * (_STRIKE_WIDTH + _STRIKE_PADDING);
         this._strikeMovieClips[_loc2_]._visible = false;
         this._strikeMovieClips[_loc2_]._alpha = _STRIKE_DIM_ALPHA;
         _loc2_ = _loc2_ + 1;
      }
      this._numberOfMisses = 0;
      this._isDisplayed = false;
   }
   function increment()
   {
      this._strikeMovieClips[this._numberOfMisses]._alpha = _STRIKE_FULL_ALPHA;
      this._numberOfMisses++;
      var _loc2_ = 0;
      while(_loc2_ < this._strikeMovieClips.length)
      {
         this._strikeMovieClips[_loc2_]._visible = true;
         _loc2_ = _loc2_ + 1;
      }
      this._isDisplayed = true;
      this._displayCounter = 0;
      delete this._container.onEnterFrame;
      this._container.onEnterFrame = mx.utils.Delegate.create(this,this.displayCheck);
   }
   function displayCheck()
   {
      var _loc2_;
      if(this._displayCounter >= _DISPLAY_TIME)
      {
         delete this._container.onEnterFrame;
         _loc2_ = 0;
         while(_loc2_ < this._strikeMovieClips.length)
         {
            this._strikeMovieClips[_loc2_]._visible = false;
            _loc2_ = _loc2_ + 1;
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
      var _loc2_ = 0;
      while(_loc2_ < this._strikeMovieClips.length)
      {
         this._strikeMovieClips[_loc2_]._visible = false;
         this._strikeMovieClips[_loc2_]._alpha = _STRIKE_DIM_ALPHA;
         _loc2_ = _loc2_ + 1;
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
