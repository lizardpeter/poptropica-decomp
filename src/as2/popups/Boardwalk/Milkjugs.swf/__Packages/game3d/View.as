class game3d.View
{
   static var MAX_DEPTH = 10000;
   var focus = -500;
   var x = 0;
   var y = 0;
   function View(f)
   {
      if(f != null)
      {
         this.focus = f;
      }
      this.cos = 1;
      this.sin = 0;
   }
   function getScale(dz)
   {
      return this.focus / (this.focus - dz);
   }
   function showClip(mc, pos)
   {
      var _loc4_ = pos.z * this.cos + (pos.y - this.y) * this.sin;
      if(isNaN(_loc4_))
      {
         return;
      }
      var _loc5_ = this.focus / (this.focus - _loc4_);
      mc._x = 320 + (pos.x - this.x) * _loc5_;
      mc._y = 240 + ((pos.y - this.y) * this.cos - pos.z * this.sin) * _loc5_;
      if(mc.noScale != true)
      {
         mc._xscale = mc._yscale = 100 * _loc5_;
      }
      for(var _loc2_ = game3d.View.MAX_DEPTH - Math.floor(_loc4_); mc.getDepth() != _loc2_ && mc._parent.getInstanceAtDepth(_loc2_) != null; _loc2_--)
      {
      }
      mc.swapDepths(_loc2_);
   }
   function getClipDepth(mc, rz)
   {
      for(var _loc1_ = game3d.View.MAX_DEPTH - Math.floor(rz); mc.getDepth() != _loc1_ && mc._parent.getInstanceAtDepth(_loc1_) != null; _loc1_--)
      {
      }
      return _loc1_;
   }
   function setAngle(theta)
   {
      this.cos = Math.cos(theta);
      this.sin = Math.sin(theta);
   }
   function setPos(xc, yc)
   {
      this.x = xc;
      this.y = yc;
   }
   function setFocus(f)
   {
      this.focus = f;
   }
   function getFocus()
   {
      return this.focus;
   }
   function stageToWorld(xc, yc, zc) /*: 9 5 4 2 */
   {
      if(zc == null)
      {
         zc = 0;
      }
      var _loc3_ = (this.focus - zc) / this.focus;
      xc = _loc3_ * (xc - 320);
      yc = _loc3_ * (yc - 240);
      return {x: xc + this.x, y: yc * this.cos + zc * this.sin + this.y, z: zc * this.cos - yc * this.sin};
   }
   function worldToStage(xc, yc, zc) /*: 9 8 5 4 */
   {
      var _loc3_ = zc * this.cos + (yc - this.y) * this.sin;
      var _loc2_ = this.focus / (this.focus - _loc3_);
      return {x: 320 + _loc2_ * (xc - this.x), y: 240 + _loc2_ * ((yc - this.y) * this.cos - zc * this.sin), z: _loc3_};
   }
   function sample(mc, xmin, xmax, ymin, ymax, zmax) /*: 14 5 12 11 7 6 10 */
   {
      mc._x = 320;
      mc._y = 240;
      mc.clear();
      mc.lineStyle(2, 0);
      var _loc13_ = 2 * (xmax - xmin) / 10;
      ymin -= this.y;
      ymax -= this.y;
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      var _loc9_ = 0;
      for(var _loc8_ = xmin; _loc8_ <= xmax; _loc8_ += _loc13_)
      {
         _loc3_ = zmax * this.cos + ymin * this.sin;
         if(_loc3_ >= 0)
         {
            _loc2_ = this.focus / (this.focus - _loc3_);
            mc.moveTo(_loc2_ * (_loc8_ - this.x), _loc2_ * (ymin * this.cos - zmax * this.sin));
            _loc9_ = 0;
            _loc3_ = ymin * this.sin;
            if(_loc3_ < 0)
            {
               _loc3_ = 0;
               _loc9_ = -ymin * this.sin / this.cos;
            }
            _loc2_ = this.focus / (this.focus - _loc3_);
            mc.lineTo(_loc2_ * (_loc8_ - this.x), _loc2_ * (ymin * this.cos - _loc9_ * this.sin));
         }
         _loc3_ = zmax * this.cos + ymax * this.sin;
         if(_loc3_ < 0)
         {
         }
         else
         {
            _loc2_ = this.focus / (this.focus - _loc3_);
            mc.moveTo(_loc2_ * (_loc8_ - this.x), _loc2_ * (ymax * this.cos - zmax * this.sin));
            _loc9_ = 0;
            _loc3_ = ymax * this.sin;
            if(_loc3_ < 0)
            {
               _loc3_ = 0;
               _loc9_ = -ymax * this.sin / this.cos;
            }
            _loc2_ = this.focus / (this.focus - _loc3_);
            mc.lineTo(_loc2_ * (_loc8_ - this.x), _loc2_ * (ymax * this.cos - _loc9_ * this.sin));
         }
      }
      _loc13_ = zmax / 8;
      for(var _loc4_ = 0; _loc4_ <= zmax; _loc4_ += _loc13_)
      {
         _loc3_ = _loc4_ * this.cos + ymax * this.sin;
         if(_loc3_ >= 0)
         {
            _loc2_ = this.focus / (this.focus - _loc3_);
            mc.moveTo(_loc2_ * (xmin - this.x), _loc2_ * (ymax * this.cos - _loc4_ * this.sin));
            mc.lineTo(_loc2_ * (xmax - this.x), _loc2_ * (ymax * this.cos - _loc4_ * this.sin));
         }
         _loc3_ = _loc4_ * this.cos + ymin * this.sin;
         if(_loc3_ < 0)
         {
         }
         else
         {
            _loc2_ = this.focus / (this.focus - _loc3_);
            mc.moveTo(_loc2_ * (xmin - this.x), _loc2_ * (ymin * this.cos - _loc4_ * this.sin));
            mc.lineTo(_loc2_ * (xmax - this.x), _loc2_ * (ymin * this.cos - _loc4_ * this.sin));
         }
      }
   }
}
