class Jar extends game3d.Entity
{
   var _height;
   var _parent;
   var cur_max;
   var halfh;
   var hitCode;
   var hitType;
   var max_dy;
   var noScale;
   var pos;
   var radius;
   var slope;
   var topR;
   function Jar()
   {
      super();
      this.hitCode = this.hitType = 0;
      this.noScale = true;
      this.halfh = this._height / 2;
   }
   function scaleVars(s)
   {
      this.radius *= s;
      this.halfh *= s;
      this.topR = this.radius / 4;
      this.cur_max = this.max_dy = -0.16666666666666666 * this.halfh;
      this.slope = (this.radius - this.topR) / (this.halfh + this.max_dy);
   }
   function getRadius(dy)
   {
      if(dy < this.max_dy)
      {
         return this.topR + this.slope * (this.halfh + dy);
      }
      return this.radius;
   }
   function tryHit(ring)
   {
      var _loc8_ = ring.pos;
      var _loc9_ = this.pos.y - _loc8_.y;
      if(Math.abs(_loc9_) > this.halfh)
      {
         return undefined;
      }
      var _loc4_ = this.pos.x - _loc8_.x;
      var _loc3_ = this.pos.z - _loc8_.z;
      var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      if(_loc9_ > 0)
      {
         if(_loc2_ <= 1.2 * (ring.innerR - this.topR))
         {
            this.cur_max -= 8;
            ring.doCatch(this);
            this._parent._parent.gotRing(ring,this);
            return undefined;
         }
         if(_loc2_ >= ring.radius + this.topR)
         {
            return undefined;
         }
      }
      else
      {
         if(_loc2_ > ring.radius + this.radius)
         {
            return undefined;
         }
         if(_loc2_ < 1)
         {
            _loc2_ = 1;
         }
      }
      _loc4_ /= _loc2_;
      _loc3_ /= _loc2_;
      var _loc6_ = ring.vel;
      var _loc7_ = _loc6_.x * _loc4_ + _loc6_.z * _loc3_;
      if(_loc7_ < 0)
      {
         return undefined;
      }
      _loc7_ *= -1.5;
      _loc6_.x += _loc7_ * _loc4_;
      _loc6_.z += _loc7_ * _loc3_;
   }
}
