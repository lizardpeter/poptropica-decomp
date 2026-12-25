class Mirror extends MovieClip
{
   static var ARM_LEN = 72;
   static var RADIUS = 68;
   static var MIN_ANGLE = -80;
   static var MAX_ANGLE = 80;
   static var DEG_PER_RAD = 57.29577951308232;
   static var RAD_PER_DEG = 0.017453292519943295;
   function Mirror()
   {
      super();
      this.onRollOver = _root.useArrow;
      this.onRelease = this.onReleaseOutside = this.doRelease;
      var _loc5_ = Math.cos(Mirror.RAD_PER_DEG * this._rotation);
      var _loc4_ = Math.sin(Mirror.RAD_PER_DEG * this._rotation);
      if(this._xscale < 0)
      {
         _loc5_ = -_loc5_;
         _loc4_ = -_loc4_;
      }
      this.myRay = new Ray(this._x + Mirror.ARM_LEN * _loc5_, this._y + Mirror.ARM_LEN * _loc4_, -_loc4_, _loc5_);
   }
   function doRotate()
   {
      var _loc5_ = this._parent._xmouse - this._x;
      var _loc4_ = this._parent._ymouse - this._y;
      this._rotation += 0.625 * Mirror.DEG_PER_RAD * Math.atan2(Mirror.lastX * _loc4_ - Mirror.lastY * _loc5_, _loc5_ * Mirror.lastX + _loc4_ * Mirror.lastY);
      if(this._rotation < Mirror.MIN_ANGLE)
      {
         this._rotation = Mirror.MIN_ANGLE;
      }
      else if(this._rotation > Mirror.MAX_ANGLE)
      {
         this._rotation = Mirror.MAX_ANGLE;
      }
      Mirror.lastX = _loc5_;
      Mirror.lastY = _loc4_;
      var _loc3_ = Math.cos(Mirror.RAD_PER_DEG * this._rotation);
      var _loc2_ = Math.sin(Mirror.RAD_PER_DEG * this._rotation);
      if(this._xscale < 0)
      {
         _loc2_ = -_loc2_;
         _loc3_ = -_loc3_;
      }
      this.myRay.sin = _loc3_;
      this.myRay.cos = -_loc2_;
      this.myRay.x = this._x + Mirror.ARM_LEN * _loc3_;
      this.myRay.y = this._y + Mirror.ARM_LEN * _loc2_;
      this._parent.updateShield();
   }
   function testHit(r1, r2) /*: 13 2 8 */
   {
      var _loc6_ = r1.cross(this.myRay);
      if(_loc6_ >= 0)
      {
         return null;
      }
      var _loc10_ = r1.cos * (r1.x - this.myRay.x) + r1.sin * (r1.y - this.myRay.y);
      var _loc4_ = (r1.cos * (r1.y - this.myRay.y) - r1.sin * (r1.x - this.myRay.x)) / _loc6_;
      var _loc3_ = (r2.cos * (r2.y - this.myRay.y) - r2.sin * (r2.x - this.myRay.x)) / _loc6_;
      if(_loc3_ > _loc4_)
      {
         _loc9_ = _loc4_;
         _loc4_ = _loc3_;
         _loc3_ = _loc9_;
      }
      if(_loc3_ > Mirror.RADIUS || _loc4_ < -Mirror.RADIUS)
      {
         return null;
      }
      if(_loc3_ < -Mirror.RADIUS)
      {
         _loc3_ = -Mirror.RADIUS;
      }
      if(_loc4_ > Mirror.RADIUS)
      {
         _loc4_ = Mirror.RADIUS;
      }
      _loc6_ = -2 * this.myRay.cross(r1);
      var _loc5_ = r1.cos - _loc6_ * this.myRay.sin;
      var _loc7_ = r1.sin + _loc6_ * this.myRay.cos;
      _loc6_ = Math.sqrt(_loc5_ * _loc5_ + _loc7_ * _loc7_);
      _loc5_ /= _loc6_;
      _loc7_ /= _loc6_;
      return {low: new Ray(this.myRay.x + _loc3_ * this.myRay.cos, this.myRay.y + _loc3_ * this.myRay.sin, _loc5_, _loc7_), high: new Ray(this.myRay.x + _loc4_ * this.myRay.cos, this.myRay.y + _loc4_ * this.myRay.sin, _loc5_, _loc7_), d: 1.8 * Math.abs(_loc10_)};
   }
   function getRay()
   {
      return this.myRay;
   }
   function update()
   {
      var _loc3_ = Math.cos(Mirror.RAD_PER_DEG * this._rotation);
      var _loc2_ = Math.sin(Mirror.RAD_PER_DEG * this._rotation);
      if(this._xscale < 0)
      {
         _loc2_ = -_loc2_;
         _loc3_ = -_loc3_;
      }
      this.myRay.cos = -_loc2_;
      this.myRay.sin = _loc3_;
      this.myRay.x = this._x + Mirror.ARM_LEN * _loc3_;
      this.myRay.y = this._y + Mirror.ARM_LEN * _loc2_;
   }
   function onPress()
   {
      var _loc3_ = this._parent.char._x - this._x;
      var _loc2_ = this._parent.char._y - (this._y + 100);
      if(Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_) > 160)
      {
         this._parent.char.clickClipTarget(this);
         return;
      }
      Mirror.lastX = this._parent._xmouse - this._x;
      Mirror.lastY = this._parent._ymouse - this._y;
      this.onEnterFrame = this.doRotate;
   }
   function doRelease()
   {
      this._parent.updateShield();
      this._parent.mirrorMoved();
      delete this.onEnterFrame;
   }
}
