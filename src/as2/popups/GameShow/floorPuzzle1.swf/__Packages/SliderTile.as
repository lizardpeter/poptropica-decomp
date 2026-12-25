class SliderTile extends MovieClip
{
   function SliderTile()
   {
      super();
      this.doEnable();
      var _loc3_ = this.createEmptyMovieClip("hit", this.getNextHighestDepth());
      _loc3_.lineStyle(0, 0, 0);
      _loc3_.beginFill(0, 0);
      _loc3_.moveTo(0, 0);
      _loc3_.lineTo(this._width, 0);
      _loc3_.lineTo(this._width, this._height);
      _loc3_.lineTo(0, this._height);
      this.endFill();
   }
   function doEnable()
   {
      this.onPress = this.doPress;
      this.onRelease = this.onReleaseOutside = this.doRelease;
   }
   function doDisable()
   {
      delete this.onPress;
      delete this.onRelease;
      delete this.onReleaseOutside;
   }
   function doPress()
   {
      SliderTile.Puzzle.grabTile(this);
   }
   function doRelease()
   {
      SliderTile.Puzzle.releaseTile(this);
   }
   function doReturn()
   {
      this.onEnterFrame = this.returnTile;
   }
   function returnTile()
   {
      var _loc3_ = SliderTile.Puzzle.getColX(this.col);
      var _loc2_ = SliderTile.Puzzle.getRowY(this.row);
      this._x += (_loc3_ - this._x) / 6;
      this._y += (_loc2_ - this._y) / 6;
      if(Math.abs(this._x - _loc3_) < 1 && Math.abs(this._y - _loc2_) < 1)
      {
         this._x = _loc3_;
         this._y = _loc2_;
         delete this.onEnterFrame;
         SliderTile.Puzzle.checkWin();
      }
   }
}
