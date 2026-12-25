class ClipType
{
   function ClipType(mc)
   {
      this.hits = [];
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      for(var _loc10_ in mc)
      {
         _loc2_ = mc[_loc10_];
         if(typeof _loc2_ != "movieclip" || _loc2_.id != "hit")
         {
            continue;
         }
         _loc3_ = {w: _loc2_._width, h: _loc2_._height, angle: _loc2_._rotation, dx: _loc2_._x, dy: _loc2_._y};
         if(_loc2_.funcName == "platformHit")
         {
            _loc3_.type = "PlatformHit";
         }
         else if(_loc2_.funcName == "wallHit")
         {
            _loc3_.type = "WallHit";
         }
         else if(_loc2_.funcName == "ceilingHit")
         {
            _loc3_.type = "CeilingHit";
         }
         _loc2_.swapDepths(1);
         _loc2_.removeMovieClip();
         this.hits.push(_loc3_);
      }
      if(mc.clipClass != null)
      {
         this.clipClass = mc.clipClass;
      }
      this.baseY = mc.waterLine._y;
      this.bitmap = new flash.display.BitmapData(Math.ceil(mc._width), Math.ceil(mc._height), true, 0);
      this.bitmap.draw(mc, new flash.geom.Matrix(1, 0, 0, 1, mc._width / 2, mc._height / 2));
   }
   function create(base, name, x, y, depth) /*: 9 5 4 7 8 6 */
   {
      var _loc2_ = undefined;
      if(this.clipClass != null)
      {
         _loc2_ = base.attachMovie(this.clipClass, name, depth);
      }
      else
      {
         _loc2_ = base.attachMovie("ScrollClip", name, depth);
      }
      var _loc3_ = _loc2_.createEmptyMovieClip("bm", 1);
      _loc3_.attachBitmap(this.bitmap, 1, null, true);
      _loc3_._x = -this.bitmap.width / 2;
      _loc3_._y = -this.bitmap.height / 2;
      _loc2_._x = x;
      _loc2_._y = y - this.baseY;
      _loc2_.init(this.makeHits(_loc2_, x, _loc2_._y));
      return _loc2_;
   }
   function makeHits(clip, x, y) /*: 10 7 9 8 */
   {
      var _loc5_ = clip._parent.getNextHighestDepth();
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      var _loc6_ = [];
      for(var _loc4_ = this.hits.length - 1; _loc4_ >= 0; _loc4_--)
      {
         _loc3_ = this.hits[_loc4_];
         _loc2_ = clip._parent.attachMovie(_loc3_.type, "hit" + _loc5_, _loc5_++);
         if(_loc3_.type == "PlatformHit")
         {
            _loc2_.funcName = "platformHit";
         }
         _loc2_.dy = _loc3_.dy;
         _loc2_.dx = _loc3_.dx;
         _loc2_._x = x + _loc3_.dx;
         _loc2_._alpha = 0;
         _loc2_._y = y + _loc3_.dy;
         _loc2_._width = _loc3_.w;
         _loc2_._height = _loc3_.h;
         _loc2_._rotation = _loc3_.angle;
         _loc6_.push(_loc2_);
      }
      return _loc6_;
   }
}
