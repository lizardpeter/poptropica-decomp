class ClipCreator
{
   var ClipTypes = ["Clip0", "Clip1", "Clip2", "Clip3", "Clip4", "Clip5", "Clip6", "Clip7", "Clip8"];
   function ClipCreator(mc, depther)
   {
      this.base = mc;
      this.depthMgr = depther;
      this.makeSamples();
   }
   function makeSamples()
   {
      var _loc5_ = this.base.createEmptyMovieClip("samples", this.depthMgr.getForeDepth());
      var _loc4_ = 1;
      var _loc3_ = undefined;
      for(var _loc2_ = this.ClipTypes.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc3_ = _loc5_.attachMovie(this.ClipTypes[_loc2_], this.ClipTypes[_loc2_], _loc4_++);
         _loc3_.waterLine._visible = false;
      }
      _loc3_ = _loc5_.attachMovie("EndClip", "endClip", _loc4_++);
   }
   function initTypes()
   {
      var _loc4_ = this.base.samples;
      var _loc3_ = undefined;
      for(var _loc2_ = this.ClipTypes.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc3_ = _loc4_[this.ClipTypes[_loc2_]];
         this.ClipTypes[_loc2_] = new ClipType(_loc3_);
      }
      this.EndType = new ClipType(_loc4_.endClip);
      _loc4_.removeMovieClip();
   }
   function makeClip(ind, x, y) /*: 7 4 6 5 */
   {
      var _loc3_ = this.ClipTypes[ind];
      var _loc2_ = this.depthMgr.getMidDepth();
      return _loc3_.create(this.base, "clip" + _loc2_, x, y, _loc2_);
   }
   function fillClips(x1, x2, clipY) /*: 8 7 6 5 */
   {
      var _loc2_ = this.makeClip(Math.ceil(4 * Math.random()), x1 + 100 + 100 * Math.random(), clipY);
      _loc2_.moveX(_loc2_._width / 2);
      var _loc3_ = _loc2_._x + _loc2_._width / 2;
      var _loc4_ = [_loc2_];
      while(_loc3_ < x2)
      {
         _loc2_ = this.makeClip(Math.ceil(4 * Math.random()), _loc3_ + 100 + 100 * Math.random(), clipY);
         _loc2_.moveX(_loc2_._width / 2);
         _loc4_.push(_loc2_);
         _loc3_ = _loc2_._x + _loc2_._width / 2;
      }
      return _loc4_;
   }
   function makeRocks(x, y) /*: 7 6 5 */
   {
      var _loc2_ = this.base.attachMovie("EndRocks", "rTemp", this.depthMgr.getForeDepth());
      _loc2_._x = x;
      _loc2_._y = y;
      var _loc4_ = new flash.display.BitmapData(_loc2_._width, _loc2_._height, true, 0);
      _loc4_.draw(_loc2_, new flash.geom.Matrix(1, 0, 0, 1, _loc2_._width / 2, _loc2_._height / 2));
      var _loc3_ = this.base.createEmptyMovieClip("rocks", this.depthMgr.getForeDepth());
      _loc3_.attachBitmap(_loc4_, 10, null, true);
      _loc3_._x = x - _loc2_._width / 2;
      _loc3_._y = y - _loc2_._height / 2;
      _loc2_.removeMovieClip();
      _loc2_ = _loc3_.attachMovie("Waterfall", "wf", 1);
      _loc2_._x = 0.8 * _loc3_._width;
      return _loc3_;
   }
   function makeEnd(x, y) /*: 4 3 2 */
   {
      return this.EndType.create(this.base, "endClip", x, y, this.depthMgr.getBackDepth(), "ScrollClip");
   }
}
