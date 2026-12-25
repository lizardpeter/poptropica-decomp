class ComplexPipe
{
   var _container;
   var _floodsHorizontally;
   var _isFlooding;
   var _mainPipe;
   var _pipeMask;
   var _tintedPipe;
   static var _FLOOD_SPEED = 20;
   function ComplexPipe(parentContainer, id, mainPipeLibraryID, tintedPipeLibraryID, floodHorizontally)
   {
      this._container = parentContainer.createEmptyMovieClip("complexPipeContainer" + id + "MC",parentContainer.getNextHighestDepth());
      this._mainPipe = this._container.createEmptyMovieClip("complexPipeMainPipe" + id + "MC",this._container.getNextHighestDepth());
      this._mainPipe.attachMovie(mainPipeLibraryID,"complexPipeMainPipeImage" + id + "MC",this._mainPipe.getNextHighestDepth());
      this._tintedPipe = this._container.createEmptyMovieClip("complexPipeTintedPipe" + id + "MC",this._container.getNextHighestDepth());
      this._tintedPipe.attachMovie(tintedPipeLibraryID,"complexPipeTintedPipeImage" + id + "MC",this._tintedPipe.getNextHighestDepth());
      this._pipeMask = this._container.createEmptyMovieClip("complexPipeMaskPipe" + id + "MC",this._container.getNextHighestDepth());
      this._pipeMask.attachMovie(mainPipeLibraryID,"complexPipeMaskPipeImage" + id + "MC",this._pipeMask.getNextHighestDepth());
      this._tintedPipe.setMask(this._pipeMask);
      this._pipeMask._xscale = this._pipeMask._yscale = 0;
      this._floodsHorizontally = floodHorizontally;
      this._isFlooding = false;
   }
   function setLocation(newLocationX, newLocationY)
   {
      this._container._x = newLocationX;
      this._container._y = newLocationY;
   }
   function get isFlooding()
   {
      return this._isFlooding;
   }
   function initFloodPipe()
   {
      if(this._floodsHorizontally)
      {
         this._pipeMask._yscale = 100;
      }
      else
      {
         this._pipeMask._xscale = 100;
      }
      this._isFlooding = true;
      this._container.onEnterFrame = Delegate.create(this,this.floodPipe);
   }
   function floodPipe()
   {
      if(this._floodsHorizontally)
      {
         this._pipeMask._xscale += _FLOOD_SPEED;
         if(this._pipeMask._xscale >= 100)
         {
            this.stopFlooding();
         }
      }
      else
      {
         this._pipeMask._yscale += _FLOOD_SPEED;
         if(this._pipeMask._yscale >= 100)
         {
            this.stopFlooding();
         }
      }
   }
   function stopFlooding()
   {
      delete this._container.onEnterFrame;
      this._isFlooding = false;
   }
   function clearPipe()
   {
      delete this._container.onEnterFrame;
      this._isFlooding = false;
      this._pipeMask._xscale = this._pipeMask._yscale = 0;
   }
}
