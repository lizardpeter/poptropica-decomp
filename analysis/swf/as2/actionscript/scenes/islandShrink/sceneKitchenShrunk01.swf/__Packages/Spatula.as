class Spatula extends Entity
{
   var _rotation;
   var _x;
   var _y;
   var backHit;
   var bitClip;
   var charForces;
   var frontHit;
   var hittable;
   var omega;
   var onEnterFrame;
   var platform;
   var playerHit;
   static var MAX_ANGLE = 18;
   static var MIN_ANGLE = 0;
   function Spatula()
   {
      super();
      this.hittable = true;
      this.playerHit = false;
   }
   function init()
   {
      super.init();
      this.charForces = {};
      this.frontHit = Entity.CurScene.spatulaFront;
      this.backHit = Entity.CurScene.spatulaBack;
      this.platform = Entity.CurScene.spatPlat;
      this.omega = 0;
      var _loc4_ = this.frontHit._x - this._x;
      var _loc3_ = this.frontHit._y - this._y;
      this.frontHit.dist = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      this.frontHit.dtheta = Math.atan2(_loc3_,_loc4_);
      this.frontHit.drotate = this.frontHit._rotation - this._rotation;
      _loc4_ = this.backHit._x - this._x;
      _loc3_ = this.backHit._y - this._y;
      this.backHit.dist = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      this.backHit.dtheta = Math.atan2(_loc3_,_loc4_);
      this.backHit.drotate = this.backHit._rotation - this._rotation;
      this.onEnterFrame = this.doRotate;
   }
   function doHit(char)
   {
      if(char.currentHit == this.frontHit)
      {
         if(MAX_ANGLE - this._rotation > 2)
         {
            if(this.playerHit == false)
            {
               Entity.CurScene.panChar = this;
               this.playerHit = true;
               this.omega += char.vSpeed / 14;
               this.platform.id = null;
            }
            else
            {
               this.omega += 1;
            }
         }
         this.getForces(char._x,char._y,this.charForces);
         if(this.charForces.fy < -4)
         {
            char.airControl = false;
            char.speed += 12 * this.charForces.fx;
            char.vSpeed += 4 * this.charForces.fy;
         }
         this.onEnterFrame = this.doRotate;
      }
      else
      {
         this.platform.id = "hit";
         if(this.playerHit == true)
         {
            Entity.CurScene.panChar = char;
            this.playerHit = false;
         }
      }
      return false;
   }
   function doRotate()
   {
      this.omega = 0.9 * (this.omega - this._rotation / 18);
      this._rotation += this.omega;
      if(this._rotation > MAX_ANGLE)
      {
         this._rotation = MAX_ANGLE;
         this.omega *= -0.1;
      }
      else if(this._rotation <= MIN_ANGLE)
      {
         this._rotation = MIN_ANGLE;
         this.omega = 0;
         if(Math.abs(this.omega) < 1)
         {
            this.omega = 0;
            delete this.onEnterFrame;
         }
      }
      this.frontHit._rotation = this._rotation + this.frontHit.drotate;
      var _loc2_ = Entity.RAD_PER_DEG * this._rotation + this.frontHit.dtheta;
      this.frontHit._x = this._x + this.frontHit.dist * Math.cos(_loc2_);
      this.frontHit._y = this._y + this.frontHit.dist * Math.sin(_loc2_);
      this.backHit._rotation = this._rotation + this.backHit.drotate;
      this.backHit.cos = Math.cos(Entity.RAD_PER_DEG * this.backHit._rotation);
      this.backHit.sin = Math.sin(Entity.RAD_PER_DEG * this.backHit._rotation);
      _loc2_ = Entity.RAD_PER_DEG * this._rotation + this.backHit.dtheta;
      this.backHit._x = this._x + this.backHit.dist * Math.cos(_loc2_);
      this.backHit._y = this._y + this.backHit.dist * Math.sin(_loc2_);
   }
   function getForces(x, y, res)
   {
      x -= this._x;
      y -= this._y;
      var _loc2_ = Math.sqrt(x * x + y * y);
      if(_loc2_ == 0)
      {
         _loc2_ = 1;
      }
      var _loc3_ = Entity.RAD_PER_DEG * this.omega * _loc2_;
      res.fx = _loc3_ * ((- y) / _loc2_);
      res.fy = _loc3_ * (x / _loc2_);
   }
   function getMinX()
   {
      return this._x + this.bitClip._x;
   }
   function getMaxX()
   {
      return this._x + this.bitClip._x + this.bitClip._width;
   }
}
