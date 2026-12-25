class BumperCar extends MovieClip
{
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
      if(BumperCar.CAR_HEIGHT == null)
      {
         BumperCar.CAR_HEIGHT = this._height / 2;
         BumperCar.RADIUS2 = BumperCar.CAR_HEIGHT * BumperCar.CAR_HEIGHT + BumperCar.CAR_FRONT * BumperCar.CAR_FRONT;
         BumperCar.RADIUS = Math.sqrt(BumperCar.RADIUS2);
      }
   }
   function init(sx, sy) /*: 4 3 2 */
   {
      this.x = sx;
      this.y = sy;
      this.theta = 6.283185307179586 * Math.random();
      this.cos = Math.cos(this.theta);
      this.sin = Math.sin(this.theta);
      this._rotation = this.theta * BumperCar.DEG_PER_RAD;
      this.updateRect();
   }
   function setPos(sx, sy) /*: 4 3 2 */
   {
      this.rect.translate(sx - this.x, sy - this.y);
      this.x = sx;
      this.y = sy;
   }
   function doUpdate()
   {
      this.x += this.vx;
      this.y += this.vy;
      this.vx *= BumperCar.MOVE_DAMP;
      this.vy *= BumperCar.MOVE_DAMP;
      this.theta += this.omega;
      this.omega *= BumperCar.TURN_DAMP;
      this._rotation = this.theta * BumperCar.DEG_PER_RAD;
      this.cos = Math.cos(this.theta);
      this.sin = Math.sin(this.theta);
      this.rect = new Rect();
      this.updateRect();
   }
   function testHit(car)
   {
      var _loc5_ = car.x - this.x;
      var _loc4_ = car.y - this.y;
      if(_loc5_ * _loc5_ + _loc4_ * _loc4_ > 4 * BumperCar.RADIUS2)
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
      this.rect.translate(_loc8_, _loc7_);
      this.x += _loc8_;
      this.y += _loc7_;
      car.rect.translate(-_loc8_, -_loc7_);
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
      var _loc2_ = BumperCar.CAR_HEIGHT;
      this.rect.x0 = this.x + BumperCar.CAR_BACK * this.cos + _loc2_ * this.sin;
      this.rect.y0 = this.y + BumperCar.CAR_BACK * this.sin - _loc2_ * this.cos;
      this.rect.x1 = this.x + BumperCar.CAR_FRONT * this.cos + _loc2_ * this.sin;
      this.rect.y1 = this.y + BumperCar.CAR_FRONT * this.sin - _loc2_ * this.cos;
      this.rect.x2 = this.x + BumperCar.CAR_FRONT * this.cos - _loc2_ * this.sin;
      this.rect.y2 = this.y + BumperCar.CAR_FRONT * this.sin + _loc2_ * this.cos;
      this.rect.x3 = this.x + BumperCar.CAR_BACK * this.cos - _loc2_ * this.sin;
      this.rect.y3 = this.y + BumperCar.CAR_BACK * this.sin + _loc2_ * this.cos;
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
      this.vx += BumperCar.THRUST * this.cos;
      this.vy += BumperCar.THRUST * this.sin;
   }
   function turn(amt)
   {
      if(amt > 0)
      {
         this.omega += BumperCar.TURN_ACC;
      }
      else
      {
         this.omega -= BumperCar.TURN_ACC;
      }
      if(Math.abs(this.omega) > BumperCar.MAX_TURN)
      {
         this.omega = this.omega > 0 ? BumperCar.MAX_TURN : -BumperCar.MAX_TURN;
      }
   }
}
