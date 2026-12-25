class topDown.euclid.Rect extends topDown.euclid.Geometry
{
   function Rect(cx, cy, w, h) /*: 7 4 3 6 5 */
   {
      super();
      this.x = cx;
      this.y = cy;
      this.halfW = w / 2;
      this.halfH = h / 2;
      this.ux = 1;
      this.uy = 0;
      this.vx = 0;
      this.vy = 1;
   }
   function getCollisionPt(rect, collision, ax, ay, halfL) /*: 13 2 10 12 11 6 */
   {
      var _loc3_ = rect.halfW * rect.ux + rect.halfH * rect.vx;
      var _loc7_ = rect.halfW * rect.uy + rect.halfH * rect.vy;
      var _loc8_ = ax * _loc3_ + ay * _loc7_;
      if(_loc8_ > 0)
      {
         _loc8_ = -_loc8_;
         _loc3_ = -_loc3_;
         _loc7_ = -_loc7_;
      }
      var _loc4_ = rect.halfW * rect.ux - rect.halfH * rect.vx;
      var _loc9_ = rect.halfW * rect.uy - rect.halfH * rect.vy;
      var _loc5_ = ax * _loc4_ + ay * _loc9_;
      if(_loc5_ > 0)
      {
         _loc5_ = -_loc5_;
         _loc4_ = -_loc4_;
         _loc9_ = -_loc9_;
      }
      if(Math.abs(_loc8_ - _loc5_) < 2)
      {
         _loc5_ = (rect.x - this.x) * ay - (rect.y - this.y) * ax;
         _loc7_ = _loc3_ * ay - _loc7_ * ax;
         if(halfL == this.halfW)
         {
            halfL = this.halfH;
         }
         else
         {
            halfL = this.halfW;
         }
         _loc3_ = _loc5_ + _loc7_;
         if(_loc3_ > halfL)
         {
            _loc3_ = halfL;
         }
         else if(_loc3_ < -halfL)
         {
            _loc3_ = -halfL;
         }
         _loc4_ = _loc5_ - _loc7_;
         if(_loc4_ > halfL)
         {
            _loc4_ = halfL;
         }
         else if(_loc4_ < -halfL)
         {
            _loc4_ = -halfL;
         }
         _loc3_ = (_loc3_ + _loc4_) / 2;
         collision.x = rect.x + ax * _loc8_ + ay * (_loc3_ - _loc5_);
         collision.y = rect.y + ay * _loc8_ - ax * (_loc3_ - _loc5_);
      }
      else if(_loc8_ < _loc5_)
      {
         collision.x = rect.x + _loc3_;
         collision.y = rect.y + _loc7_;
      }
      else
      {
         collision.x = rect.x + _loc4_;
         collision.y = rect.y + _loc9_;
      }
   }
   function axisOverlap(box, ax, ay, halfL) /*: 9 7 6 5 8 */
   {
      var _loc3_ = (box.x - this.x) * ax + (box.y - this.y) * ay;
      var _loc4_ = Math.abs(this.halfW * (this.ux * ax + this.uy * ay)) + Math.abs(this.halfH * (this.vx * ax + this.vy * ay));
      var _loc2_ = _loc4_ + halfL - Math.abs(_loc3_);
      if(_loc2_ < 0)
      {
         return 0;
      }
      else if(_loc3_ > 0)
      {
         return _loc2_;
      }
      else
      {
         return -_loc2_;
      }
   }
   function separates(box, ax, ay, halfL) /*: 7 5 4 3 6 */
   {
      var _loc2_ = Math.abs(this.halfW * (this.ux * ax + this.uy * ay)) + Math.abs(this.halfH * (this.vx * ax + this.vy * ay));
      if(_loc2_ + halfL < Math.abs((this.x - box.x) * ax + (this.y - box.y) * ay))
      {
         return true;
      }
      return false;
   }
   function testRect(b) /*: 13 2 */
   {
      var _loc4_ = undefined;
      var _loc6_ = undefined;
      var _loc5_ = undefined;
      var _loc7_ = undefined;
      var _loc8_ = b;
      _loc6_ = b.ux;
      _loc5_ = b.uy;
      var _loc3_ = _loc4_ = this.axisOverlap(b, _loc6_, _loc5_, b.halfW);
      if(_loc3_ == 0)
      {
         return null;
      }
      else if(_loc4_ < 0)
      {
         _loc7_ = b.halfW;
         _loc6_ = -b.ux;
         _loc5_ = -b.uy;
         _loc4_ = -_loc4_;
      }
      else
      {
         _loc7_ = b.halfW;
      }
      _loc3_ = this.axisOverlap(b, b.vx, b.vy, b.halfH);
      if(_loc3_ == 0)
      {
         return null;
      }
      else if(Math.abs(_loc3_) < _loc4_)
      {
         _loc7_ = b.halfH;
         if(_loc3_ < 0)
         {
            _loc4_ = -_loc3_;
            _loc6_ = -b.vx;
            _loc5_ = -b.vy;
         }
         else
         {
            _loc4_ = _loc3_;
            _loc6_ = b.vx;
            _loc5_ = b.vy;
         }
      }
      _loc3_ = b.axisOverlap(this, this.ux, this.uy, this.halfW);
      if(_loc3_ == 0)
      {
         return null;
      }
      else if(Math.abs(_loc3_) < _loc4_)
      {
         _loc8_ = this;
         _loc7_ = this.halfW;
         if(_loc3_ < 0)
         {
            _loc4_ = -_loc3_;
            _loc6_ = this.ux;
            _loc5_ = this.uy;
         }
         else
         {
            _loc4_ = _loc3_;
            _loc6_ = -this.ux;
            _loc5_ = -this.uy;
         }
      }
      _loc3_ = b.axisOverlap(this, this.vx, this.vy, this.halfH);
      if(_loc3_ == 0)
      {
         return null;
      }
      else if(Math.abs(_loc3_) < _loc4_)
      {
         _loc8_ = this;
         _loc7_ = this.halfH;
         if(_loc3_ < 0)
         {
            _loc4_ = -_loc3_;
            _loc6_ = this.vx;
            _loc5_ = this.vy;
         }
         else
         {
            _loc4_ = _loc3_;
            _loc6_ = -this.vx;
            _loc5_ = -this.vy;
         }
      }
      var _loc9_ = {s: _loc4_, nx: _loc6_, ny: _loc5_};
      if(_loc8_ == this)
      {
         this.getCollisionPt(b, _loc9_, _loc6_, _loc5_, _loc7_);
      }
      else
      {
         b.getCollisionPt(this, _loc9_, -_loc6_, -_loc5_, _loc7_);
      }
      return _loc9_;
   }
   function testCircle(circ) /*: 11 2 */
   {
      var _loc7_ = circ.x - this.x;
      var _loc6_ = circ.y - this.y;
      var _loc5_ = 0;
      var _loc4_ = this.ux * _loc7_ + this.uy * _loc6_;
      if(Math.abs(_loc4_) > this.halfW + circ.radius)
      {
         return null;
      }
      else if(_loc4_ < -this.halfW)
      {
         _loc5_ += 1;
      }
      else if(_loc4_ > this.halfW)
      {
         _loc5_ += 1;
      }
      var _loc3_ = this.vx * _loc7_ + this.vy * _loc6_;
      if(Math.abs(_loc3_) > this.halfH + circ.radius)
      {
         return null;
      }
      else if(_loc3_ < -this.halfH)
      {
         _loc5_ += 2;
      }
      else if(_loc3_ > this.halfH)
      {
         _loc5_ += 2;
      }
      if(_loc5_ == 0)
      {
         if(_loc4_ > 0)
         {
            _loc4_ = this.halfW + circ.radius - _loc4_;
         }
         else
         {
            _loc4_ = 0 - (this.halfW + circ.radius) - _loc4_;
         }
         if(_loc3_ > 0)
         {
            _loc3_ = this.halfH + circ.radius - _loc3_;
         }
         else
         {
            _loc3_ = 0 - (this.halfH + circ.radius) - _loc3_;
         }
         if(Math.abs(_loc4_) < Math.abs(_loc3_))
         {
            return _loc4_ >= 0 ? {s: _loc4_, nx: this.ux, ny: this.uy, x: circ.x + (_loc4_ - circ.radius) * this.ux, y: circ.y + (_loc4_ - circ.radius) * this.uy} : {s: -_loc4_, nx: -this.ux, ny: -this.uy, x: circ.x + (_loc4_ + circ.radius) * this.ux, y: circ.y + (_loc4_ + circ.radius) * this.uy};
         }
         else
         {
            return _loc3_ >= 0 ? {s: _loc3_, nx: this.vx, ny: this.vy, x: circ.x + (_loc3_ - circ.radius) * this.vx, y: circ.y + (_loc3_ - circ.radius) * this.vy} : {s: -_loc3_, nx: -this.vx, ny: -this.vy, x: circ.x + (_loc3_ + circ.radius) * this.vx, y: circ.y + (_loc3_ + circ.radius) * this.vy};
         }
      }
      else if(_loc5_ == 1)
      {
         if(_loc4_ >= 0)
         {
            return {nx: this.ux, ny: this.uy, s: this.halfW + circ.radius - _loc4_, x: circ.x - this.ux * (_loc4_ - this.halfW), y: circ.y - this.uy * (_loc4_ - this.halfW)};
         }
         else
         {
            return {nx: -this.ux, ny: -this.uy, s: this.halfW + circ.radius + _loc4_, x: circ.x - this.ux * (this.halfW + _loc4_), y: circ.y - this.uy * (this.halfW + _loc4_)};
         }
      }
      else if(_loc5_ == 2)
      {
         if(_loc3_ >= 0)
         {
            return {nx: this.vx, ny: this.vy, s: this.halfH + circ.radius - _loc3_, x: circ.x - this.vx * (_loc3_ - this.halfH), y: circ.y - this.vy * (_loc3_ - this.halfH)};
         }
         else
         {
            return {nx: -this.vx, ny: -this.vy, s: this.halfH + circ.radius + _loc3_, x: circ.x - this.vx * (_loc3_ + this.halfH), y: circ.y - this.vy * (_loc3_ + this.halfH)};
         }
      }
      else
      {
         _loc4_ = _loc4_ >= 0 ? _loc4_ - this.halfW : _loc4_ + this.halfW;
         _loc3_ = _loc3_ >= 0 ? _loc3_ - this.halfH : _loc3_ + this.halfH;
         _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
         if(_loc5_ > circ.radius)
         {
            return null;
         }
         _loc7_ = _loc4_ * this.ux + _loc3_ * this.vx;
         _loc6_ = _loc4_ * this.uy + _loc3_ * this.vy;
         return {s: circ.radius - _loc5_, x: circ.x - _loc7_, y: circ.y - _loc6_, nx: _loc7_ / _loc5_, ny: _loc6_ / _loc5_};
      }
      return null;
   }
   function closestPt(px, py) /*: 9 8 7 */
   {
      var _loc6_ = px - this.x;
      var _loc5_ = py - this.y;
      var _loc3_ = this.ux * _loc6_ + this.uy * _loc5_;
      var _loc4_ = true;
      if(_loc3_ < -this.halfW)
      {
         _loc3_ = -this.halfW;
         _loc4_ = false;
      }
      else if(_loc3_ > this.halfW)
      {
         _loc3_ = this.halfW;
         _loc4_ = false;
      }
      var _loc2_ = this.vx * _loc6_ + this.vy * _loc5_;
      if(_loc2_ < -this.halfH)
      {
         _loc2_ = -this.halfH;
         _loc4_ = false;
      }
      else if(_loc2_ > this.halfH)
      {
         _loc2_ = this.halfH;
         _loc4_ = false;
      }
      if(_loc4_ == true)
      {
         if(this.halfW - Math.abs(_loc3_) < this.halfH - Math.abs(_loc2_))
         {
            return _loc3_ > 0 ? {x: this.x + this.halfW * this.ux, y: this.y + this.halfW * this.uy} : {x: this.x - this.halfW * this.ux, y: this.y - this.halfW * this.uy};
         }
         else
         {
            return _loc2_ > 0 ? {x: this.x + this.halfH * this.vx, y: this.y + this.halfH * this.vy} : {x: this.x - this.halfH * this.vx, y: this.y - this.halfH * this.vy};
         }
      }
      return {x: this.x + _loc3_ * this.ux + _loc2_ * this.vx, y: this.y + _loc3_ * this.uy + _loc2_ * this.vy};
   }
   function getMoment()
   {
      return (this.halfH * this.halfH + this.halfW * this.halfW) / 3;
   }
   function getWidth()
   {
      if(this.ux > 0)
      {
         if(this.vx > 0)
         {
            return 2 * (this.halfW * this.ux + this.halfH * this.vx);
         }
         else
         {
            return 2 * (this.halfW * this.ux - this.halfH * this.vx);
         }
      }
      else if(this.vx < 0)
      {
         return -2 * (this.halfW * this.ux + this.halfH * this.vx);
      }
      else
      {
         return 2 * (this.halfH * this.vx - this.halfW * this.ux);
      }
   }
   function getHeight()
   {
      if(this.uy > 0)
      {
         if(this.vy > 0)
         {
            return 2 * (this.halfW * this.uy + this.halfH * this.vy);
         }
         else
         {
            return 2 * (this.halfW * this.uy - this.halfH * this.vy);
         }
      }
      else if(this.vy < 0)
      {
         return -2 * (this.halfW * this.uy + this.halfH * this.vy);
      }
      else
      {
         return 2 * (this.halfH * this.vy - this.halfW * this.uy);
      }
   }
   function getCorner(i) /*: 5 2 */
   {
      if(i <= 1)
      {
         if(i == 0)
         {
            return {x: this.x - this.halfW * this.ux - this.halfH * this.vx, y: this.y - this.halfW * this.uy - this.halfH * this.vy};
         }
         else
         {
            return {x: this.x + this.halfW * this.ux - this.halfH * this.vx, y: this.y + this.halfW * this.uy - this.halfH * this.vy};
         }
      }
      else if(i == 2)
      {
         return {x: this.x + this.halfW * this.ux + this.halfH * this.vx, y: this.y + this.halfW * this.uy + this.halfH * this.vy};
      }
      else
      {
         return {x: this.x - this.halfW * this.ux + this.halfH * this.vx, y: this.y - this.halfW * this.uy + this.halfH * this.vy};
      }
   }
   function scale(sx, sy) /*: 4 3 2 */
   {
      this.halfW *= sx;
      this.halfH *= sy;
   }
   function translate(tx, ty) /*: 4 3 2 */
   {
      this.x += tx;
      this.y += ty;
   }
   function rotate(rad)
   {
      var _loc5_ = Math.cos(rad);
      var _loc3_ = Math.sin(rad);
      var _loc6_ = this.ux;
      var _loc4_ = this.uy;
      this.ux = _loc6_ * _loc5_ - _loc4_ * _loc3_;
      this.uy = this.ux * _loc3_ + _loc4_ * _loc5_;
      var _loc2_ = Math.sqrt(this.ux * this.ux + this.uy * this.uy);
      this.ux /= _loc2_;
      this.uy /= _loc2_;
      this.vx = -this.uy;
      this.vy = this.ux;
   }
   function setAngle(rad)
   {
      var _loc3_ = Math.cos(rad);
      var _loc2_ = Math.sin(rad);
      this.ux = _loc3_;
      this.uy = _loc2_;
      this.vx = -_loc2_;
      this.vy = _loc3_;
   }
   function orient(cos, sin) /*: 4 3 2 */
   {
      this.ux = cos;
      this.uy = sin;
      this.vx = -sin;
      this.vy = cos;
   }
}
