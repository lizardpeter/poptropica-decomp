class MilkJug extends game3d.Entity
{
   var _height;
   var _parent;
   var _rotation;
   var _width;
   var _xscale;
   var _yscale;
   var baseX;
   var baseY;
   var cos;
   var leftPt;
   var len;
   var myState;
   var noScale;
   var omega;
   var onEnterFrame;
   var pos;
   var radius;
   var rightPt;
   var sin;
   var vel;
   static var FOCUS;
   static var SCALE_RATIO;
   static var DEG_PER_RAD = 57.29577951308232;
   static var RAD_PER_DEG = 0.017453292519943295;
   static var READY = 1;
   static var HIT = 2;
   static var FALLEN = 3;
   var pivots = 3;
   function MilkJug()
   {
      super();
      this.radius = this._width / 2;
      this.len = this._height / 2;
      this.leftPt = {x:- this.radius,y:this.len};
      this.rightPt = {x:this.radius,y:this.len};
      this._xscale = this._yscale = 67;
      this.omega = 0;
      this.cos = 1;
      this.sin = 0;
      this.noScale = true;
      this.spring = 0.5;
      this.hitCode = this.hitType = 0;
      this.myState = READY;
   }
   function tryHit(b)
   {
      var _loc7_ = b.pos;
      var _loc10_ = this.pos.y - _loc7_.y;
      if(Math.abs(_loc10_) > b.radius + this.len)
      {
         return false;
      }
      var _loc3_ = this.pos.x - _loc7_.x;
      var _loc4_ = this.pos.z - _loc7_.z;
      var _loc5_ = Math.sqrt(_loc3_ * _loc3_ + _loc4_ * _loc4_);
      if(_loc5_ > b.radius + this.radius)
      {
         return false;
      }
      var _loc6_ = b.vel;
      if(_loc5_ == 0)
      {
         _loc5_ = 1;
      }
      _loc3_ /= _loc5_;
      _loc4_ /= _loc5_;
      var _loc2_ = _loc6_.x * _loc3_ + _loc6_.z * _loc4_;
      if(_loc2_ < 0)
      {
         return false;
      }
      var _loc9_;
      if(_loc2_ > 34)
      {
         this.omega += _loc2_ * _loc3_ / 80;
         this.vel.x += _loc2_ * _loc3_;
         this.vel.z += _loc2_ * _loc4_;
         this.dropJug();
      }
      else
      {
         _loc9_ = _loc2_ * _loc3_ / 40;
         this._parent._parent.onWobble(this,_loc9_);
         this.omega += _loc9_;
         this.onEnterFrame = this.doWobble;
      }
      _loc2_ *= -1.8;
      _loc6_.x += _loc2_ * _loc3_;
      _loc6_.z += _loc2_ * _loc4_;
      return true;
   }
   function rotateOn(p, dr)
   {
      this._rotation += DEG_PER_RAD * dr;
      this.cos = Math.cos(RAD_PER_DEG * this._rotation);
      this.sin = Math.sin(RAD_PER_DEG * this._rotation);
      var _loc4_ = p.x * this.cos - p.y * this.sin;
      var _loc3_ = p.x * this.sin + p.y * this.cos;
      this.pos.x = this.baseX + (p.x - _loc4_);
      this.pos.y = this.baseY + (p.y - _loc3_);
   }
   function dropJug()
   {
      this.myState = HIT;
      this.addForce(this._parent.getGravity());
      this.onEnterFrame = this.doFall;
      this._parent._parent.removeJug(this);
   }
   function doFall()
   {
      this._xscale = this._yscale = FOCUS / (FOCUS - this.pos.z) * SCALE_RATIO * 100;
      this._rotation += DEG_PER_RAD * this.omega;
      this.omega *= 0.96;
   }
   function doWobble()
   {
      if(this.pivots == 0)
      {
         this.dropJug();
         return undefined;
      }
      var _loc2_;
      this.cos = Math.cos(RAD_PER_DEG * this._rotation);
      this.sin = Math.sin(RAD_PER_DEG * this._rotation);
      if(Math.abs(this._rotation) > 2)
      {
         if(this._rotation > 0)
         {
            this.omega = 0.8 * (this.omega + (this.sin * this.len - this.cos * this.radius) / 1000);
            _loc2_ = this.rightPt;
         }
         else
         {
            this.omega = 0.8 * (this.omega + (this.sin * this.len + this.cos * this.radius) / 1000);
            _loc2_ = this.leftPt;
         }
         if(Math.abs(this._rotation) > 80)
         {
            this.dropJug();
         }
      }
      else
      {
         this.omega *= 0.8;
         if(Math.abs(this.omega) < 0.01)
         {
            if(this.pivots == 3)
            {
               this.omega = 0;
               this._rotation = 0;
               this.sin = 0;
               this.cos = 1;
               delete this.onEnterFrame;
               return undefined;
            }
            if(this.pivots == 1)
            {
               this.omega += 1.5 * this.cos * 2 * this.radius / 1000;
               _loc2_ = this.leftPt;
            }
            else
            {
               this.omega -= 1.5 * this.cos * 2 * this.radius / 1000;
               _loc2_ = this.rightPt;
            }
         }
         else if(this.omega > 0)
         {
            _loc2_ = this.rightPt;
         }
         else
         {
            _loc2_ = this.leftPt;
         }
      }
      if(_loc2_ == this.leftPt)
      {
         if(this.pivots & 1)
         {
            this.rotateOn(_loc2_,this.omega);
         }
         else
         {
            this.dropJug();
         }
      }
      else if(this.pivots & 2)
      {
         this.rotateOn(_loc2_,this.omega);
      }
      else
      {
         this.dropJug();
      }
   }
}
