class geometry.Geometry
{
   function Geometry()
   {
   }
   static function getDegrees(pt1, pt2) /*: 3 2 1 */
   {
      return geometry.Geometry.lineToDegrees(pt1.x, pt1.y, pt2.x, pt2.y);
   }
   static function lineToDegrees(x1, y1, x2, y2) /*: 10 9 7 8 6 */
   {
      var _loc4_ = y2 - y1;
      var _loc1_ = x2 - x1;
      if(_loc1_ == 0)
      {
         _loc1_ = 1e-05;
      }
      var _loc2_ = undefined;
      var _loc5_ = Math.atan(Math.abs(_loc4_) / Math.abs(_loc1_));
      var _loc3_ = _loc5_ / 3.141592653589793 * 180;
      if(_loc4_ > 0)
      {
         if(_loc1_ < 0)
         {
            _loc2_ = 180 - _loc3_;
         }
         else
         {
            _loc2_ = _loc3_;
         }
      }
      else if(_loc1_ < 0)
      {
         _loc2_ = 180 + _loc3_;
      }
      else
      {
         _loc2_ = 360 - _loc3_;
      }
      return _loc2_;
   }
   static function rectFromClip(mc)
   {
      var _loc1_ = mc.getBounds(mc._parent);
      return new flash.geom.Rectangle(_loc1_.xMin, _loc1_.yMin, _loc1_.xMax - _loc1_.xMin, _loc1_.yMax - _loc1_.yMin);
   }
   static function globalRectFromClip(mc)
   {
      var _loc2_ = mc.getBounds(_root);
      return new flash.geom.Rectangle(_loc2_.xMin, _loc2_.yMin, _loc2_.xMax - _loc2_.xMin, _loc2_.yMax - _loc2_.yMin);
   }
   static function xglobalRectFromClip(mc)
   {
      var _loc2_ = geometry.Geometry.rectFromClip(mc);
      var _loc1_ = new flash.geom.Point(_loc2_.left, _loc2_.top);
      var _loc3_ = new flash.geom.Point(_loc2_.right, _loc2_.bottom);
      mc._parent.localToGlobal(_loc1_);
      mc._parent.localToGlobal(_loc3_);
      var _loc5_ = new flash.geom.Rectangle(_loc1_.x, _loc1_.y, _loc3_.x - _loc1_.x, _loc3_.y - _loc1_.y);
      return _loc5_;
   }
   static function isOnScreen(pt)
   {
      var _loc2_ = _root.getBounds();
      return true;
   }
   static function restrainPointToRect(pt, rect)
   {
      pt.x = Math.max(pt.x, rect.left);
      pt.x = Math.min(pt.x, rect.right);
      pt.y = Math.max(pt.y, rect.top);
      pt.y = Math.min(pt.y, rect.bottom);
      return pt;
   }
   static function getRandomPtInRect(rect, margin) /*: 7 2 1 */
   {
      if(margin == undefined)
      {
         margin = 0;
      }
      var _loc4_ = rect.left + margin + random(rect.right - rect.left - margin);
      var _loc3_ = rect.top + margin + random(rect.bottom - rect.top - margin);
      return {x: _loc4_, y: _loc3_};
   }
   static function distSquared(x1, y1, x2, y2) /*: 7 6 4 5 3 */
   {
      var _loc2_ = x2 - x1;
      var _loc1_ = y2 - y1;
      return _loc2_ * _loc2_ + _loc1_ * _loc1_;
   }
   static function distance(x1, y1, x2, y2) /*: 5 4 2 3 1 */
   {
      return Math.sqrt(geometry.Geometry.distSquared(x1, y1, x2, y2));
   }
   static function lineSegmentIntersectsCircle(x1, y1, x2, y2, xc, yc, r) /*: 13 8 6 7 5 9 10 12 */
   {
      var _loc3_ = (xc - x1) * (xc - x1) + (yc - y1) * (yc - y1);
      var _loc2_ = (xc - x2) * (xc - x2) + (yc - y2) * (yc - y2);
      var _loc11_ = (x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1);
      var _loc1_ = r * r;
      var _loc4_ = undefined;
      if(_loc3_ < _loc1_ and _loc2_ > _loc1_)
      {
         _loc4_ = false;
      }
      if(_loc3_ < _loc1_ and _loc2_ > _loc1_)
      {
         _loc4_ = true;
      }
      if(_loc3_ > _loc1_ and _loc2_ < _loc1_)
      {
         _loc4_ = true;
      }
      if(_loc3_ > _loc1_ and _loc2_ > _loc1_)
      {
         if(_loc11_ + _loc2_ > _loc3_ and _loc11_ + _loc3_ > _loc2_ and Math.abs((y1 - y2) * xc + (x2 - x1) * yc + (x1 * y2 - x2 * y1)) / Math.sqrt(_loc11_) < r)
         {
            _loc4_ = true;
         }
         else
         {
            _loc4_ = false;
         }
      }
      return _loc4_;
   }
   static function pointInsideRect(x, y, rect) /*: 4 3 2 1 */
   {
      return !(x < rect.l or x > rect.r or y > rect.b or y < rect.t);
   }
   static function snapToPixel(obj)
   {
      obj._x = Math.round(obj._x);
      obj._y = Math.round(obj._y);
   }
   static function rectIntersect(r1, r2) /*: 4 3 2 */
   {
      var _loc1_ = geometry.Geometry.rectUnion(r1, r2);
      return _loc1_.width < r1.width + r2.width and _loc1_.height < r1.height + r2.height;
   }
   static function rectUnion(r1, r2) /*: 4 3 2 */
   {
      var _loc1_ = new Object();
      _loc1_.l = Math.min(r1.l, r2.l);
      _loc1_.r = Math.max(r1.r, r2.r);
      _loc1_.t = Math.min(r1.t, r2.t);
      _loc1_.b = Math.max(r1.b, r2.b);
      _loc1_.width = _loc1_.r - _loc1_.l;
      _loc1_.height = _loc1_.b - _loc1_.t;
      return _loc1_;
   }
}
