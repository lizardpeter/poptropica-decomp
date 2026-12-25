class RotateBlock extends MovieClip
{
   var omega;
   var onEnterFrame;
   var platform;
   var r;
   var rope;
   var startAngle;
   static var DELTA_MAX = 10;
   static var Y_TOP = -194;
   var hittable = true;
   function RotateBlock()
   {
      super();
      this.omega = 0;
      this.r = Math.sqrt(this._width * this._width + this._height * this._height);
      this.startAngle = this._rotation;
   }
   function init(p, myRope)
   {
      this.omega = 0;
      p.id = null;
      p.funcName = null;
      this.platform = p;
      this._parent.hitManager.addHit(this);
      this.rope = myRope;
      this.moveRope();
   }
   function breakRope()
   {
      this.hittable = false;
      this.omega = 0;
      this.onEnterFrame = this.doFall;
   }
   function doHit(char)
   {
      if(this.hitTest(char.avatar.hit) != true)
      {
         return false;
      }
      var _loc3_ = char._x - this._x;
      if(_loc3_ * char.speed > 0 || Math.abs(_loc3_) > 40)
      {
         return undefined;
      }
      char.speed = 0;
      char.accel = 0;
      if(_loc3_ > 0)
      {
         char.pushLeft = true;
         this.omega = -1;
      }
      else
      {
         char.pushRight = true;
         this.omega = 1;
      }
      this.onEnterFrame = this.doRotate;
      return true;
   }
   function doRotate()
   {
      this._rotation += this.omega;
      var _loc2_ = this._rotation - this.startAngle;
      this.omega = 0.8 * (this.omega - _loc2_ / 16);
      if(Math.abs(_loc2_) < 1 && Math.abs(this.omega) < 0.5)
      {
         this._rotation = this.startAngle;
         this.omega = 0;
         delete this.onEnterFrame;
      }
      else if(Math.abs(this._rotation) > Math.abs(this.startAngle) + DELTA_MAX)
      {
         this._rotation = this.startAngle <= 0 ? this.startAngle - DELTA_MAX : this.startAngle + DELTA_MAX;
      }
      else if(this.startAngle > 0)
      {
         if(this._rotation < 10)
         {
            this.omega = 0;
            this._rotation = 10;
         }
      }
      else if(this._rotation > -10)
      {
         this.omega = 0;
         this._rotation = -10;
      }
      this.moveRope();
   }
   function moveRope()
   {
      var _loc4_ = 0.017453292519943295 * this._rotation;
      var _loc7_ = Math.cos(_loc4_);
      var _loc6_ = Math.sin(_loc4_);
      var _loc5_ = this._yscale / 100 * Y_TOP;
      var _loc3_ = this._x - _loc5_ * _loc6_ - this.rope._x;
      var _loc2_ = this._y + _loc5_ * _loc7_ - this.rope._y;
      this.rope._rotation = 0;
      this.rope._height = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
      this.rope._rotation = 57.29577951308232 * Math.atan2(- _loc3_,_loc2_);
   }
   function doFall()
   {
      this.omega = 0.98 * (this.omega + Math.sin(0.017453292519943295 * this._rotation));
      this._rotation += this.omega;
      var _loc2_ = Math.abs(this._rotation);
      if(_loc2_ >= 90)
      {
         this._rotation = 90 * this._rotation / _loc2_;
         this.omega *= -0.5;
         if(Math.abs(this.omega) <= 1)
         {
            delete this.onEnterFrame;
            this.omega = 0;
            this.platform.id = "hit";
            this.platform.funcName = "platformHit";
         }
      }
   }
}
