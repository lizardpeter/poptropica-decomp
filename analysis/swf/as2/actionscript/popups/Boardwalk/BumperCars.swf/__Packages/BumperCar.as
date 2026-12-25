class BumperCar extends MovieClip
{
   var cos;
   var omega;
   var rect;
   var sin;
   var theta;
   var vx;
   var vy;
   var x;
   var y;
   static var CAR_HEIGHT;
   static var RADIUS;
   static var RADIUS2;
   static var MOVE_DAMP = 0.94;
   static var TURN_DAMP = 0.8;
   static var TURN_ACC = 0.02;
   static var MAX_TURN = 0.1;
   static var THRUST = 1.2;
   static var DEG_PER_RAD = 57.29577951308232;
   static var RAD_PER_DEG = 0.017453292519943295;
   static var CAR_BACK = -34;
   static var CAR_FRONT = 104;
   function BumperCar()
   {
      super();
      this.omega = this.vx = this.vy = 0;
      if(CAR_HEIGHT == null)
      {
         CAR_HEIGHT = this._height / 2;
         RADIUS2 = CAR_HEIGHT * CAR_HEIGHT + CAR_FRONT * CAR_FRONT;
         RADIUS = Math.sqrt(RADIUS2);
      }
   }
   function init(sx, sy)
   {
      this.x = sx;
      this.y = sy;
      this.theta = 6.283185307179586 * Math.random();
      this.cos = Math.cos(this.theta);
      this.sin = Math.sin(this.theta);
      this._rotation = this.theta * DEG_PER_RAD;
      this.updateRect();
   }
   function setPos(sx, sy)
   {
      this.rect.translate(sx - this.x,sy - this.y);
      this.x = sx;
      this.y = sy;
   }
   function doUpdate()
   {
      this.x += this.vx;
      this.y += this.vy;
      this.vx *= MOVE_DAMP;
      this.vy *= MOVE_DAMP;
      this.theta += this.omega;
      this.omega *= TURN_DAMP;
      this._rotation = this.theta * DEG_PER_RAD;
      this.cos = Math.cos(this.theta);
      this.sin = Math.sin(this.theta);
      this.rect = new Rect();
      this.updateRect();
   }
   function testHit(car)
   {
      var _loc5_ = car.x - this.x;
      var _loc4_ = car.y - this.y;
      if(_loc5_ * _loc5_ + _loc4_ * _loc4_ > 4 * RADIUS2)
      {
         return null;
      }
      var _loc3_ = this.rect.overlap(car.rect);
      if(_loc3_ == null)
      {
         return null;
      }
      _loc5_ = _loc3_.nx;
      _loc4_ = _loc3_.ny;
      var _loc8_ = _loc3_.s * _loc5_ / 2;
      var _loc7_ = _loc3_.s * _loc4_ / 2;
      this.rect.translate(_loc8_,_loc7_);
      this.x += _loc8_;
      this.y += _loc7_;
      car.rect.translate(- _loc8_,- _loc7_);
      car.x -= _loc8_;
      car.y -= _loc7_;
      var _loc6_ = 0.8 * ((this.vx - car.vx) * _loc5_ + (this.vy - car.vy) * _loc4_);
      _loc3_.vdot = _loc6_;
      if(_loc6_ > 0)
      {
         return null;
      }
      this.vx -= _loc6_ * _loc5_;
      this.vy -= _loc6_ * _loc4_;
      car.vx += _loc6_ * _loc5_;
      car.vy += _loc6_ * _loc4_;
      return _loc3_;
   }
   function updateRect()
   {
      var _loc2_ = CAR_HEIGHT;
      this.rect.x0 = this.x + CAR_BACK * this.cos + _loc2_ * this.sin;
      this.rect.y0 = this.y + CAR_BACK * this.sin - _loc2_ * this.cos;
      this.rect.x1 = this.x + CAR_FRONT * this.cos + _loc2_ * this.sin;
      this.rect.y1 = this.y + CAR_FRONT * this.sin - _loc2_ * this.cos;
      this.rect.x2 = this.x + CAR_FRONT * this.cos - _loc2_ * this.sin;
      this.rect.y2 = this.y + CAR_FRONT * this.sin + _loc2_ * this.cos;
      this.rect.x3 = this.x + CAR_BACK * this.cos - _loc2_ * this.sin;
      this.rect.y3 = this.y + CAR_BACK * this.sin + _loc2_ * this.cos;
   }
   function hitWallX(dx)
   {
      this.vx = -0.6 * this.vx;
      this.x += dx;
      this.rect.moveX(dx);
   }
   function hitWallY(dy)
   {
      this.vy = -0.6 * this.vy;
      this.y += dy;
      this.rect.moveY(dy);
   }
   function thrust()
   {
      this.vx += THRUST * this.cos;
      this.vy += THRUST * this.sin;
   }
   function turn(amt)
   {
      if(amt > 0)
      {
         this.omega += TURN_ACC;
      }
      else
      {
         this.omega -= TURN_ACC;
      }
      if(Math.abs(this.omega) > MAX_TURN)
      {
         this.omega = this.omega <= 0 ? - MAX_TURN : MAX_TURN;
      }
   }
}
