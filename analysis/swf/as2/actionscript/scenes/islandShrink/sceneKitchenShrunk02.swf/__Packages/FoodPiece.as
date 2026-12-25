class FoodPiece extends Mover
{
   var _rotation;
   var _width;
   var _x;
   var _y;
   var curHit;
   var hitResult;
   var hittable;
   var onEnterFrame;
   var radius;
   var vx;
   var vy;
   function FoodPiece()
   {
      super();
      this.radius = this._width / 2;
      this.hittable = false;
   }
   function init()
   {
      super.init();
      this.vx = this.vy = 0;
   }
   function enableHits()
   {
      this.placeInGrid();
      this.hitResult = {};
      this.hittable = true;
      this.onEnterFrame = this.doRoll;
   }
   function doHit(char)
   {
      var _loc2_ = char._x - this._x;
      var _loc3_ = char._y - this.radius - this._y;
      if(_loc2_ * _loc2_ + _loc3_ * _loc3_ > (this.radius + char._width / 4) * (this.radius + char._width / 4))
      {
         return false;
      }
      if(Math.abs(_loc2_) < 2)
      {
         if(_loc2_ < 0)
         {
            _loc2_ = -2;
         }
         else
         {
            _loc2_ = 2;
         }
      }
      this.vx -= 2 * (this.radius + Math.abs(_loc2_) * 2 * Math.random()) / _loc2_;
      this.onEnterFrame = this.doRoll;
      return false;
   }
   function doRoll()
   {
      this._x += this.vx;
      this._y += this.vy;
      var _loc4_ = Entity.Grid.getObjectsX(this._x);
      var _loc3_;
      var _loc5_ = false;
      this.curHit = null;
      var _loc2_ = _loc4_.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = _loc4_[_loc2_];
         if(_loc3_.radiusHit(this,this.radius,this.hitResult) == true)
         {
            this._x += this.hitResult.dx;
            this._y += this.hitResult.dy;
            this.vx = 0.8 * (this.vx + 1.2 * this.hitResult.fx);
            this.vy = 0.8 * (this.vy + 1.2 * this.hitResult.fy);
            this.curHit = _loc3_;
            break;
         }
         _loc2_ = _loc2_ - 1;
      }
      Entity.CurScene.catDish.objHit(this);
      this.updateCells();
      if(this.curHit == null)
      {
         if(this._y + this.radius > Entity.CurScene.baseGround)
         {
            this.vx *= 0.92;
            this.vy *= -0.3;
            this._y = Entity.CurScene.baseGround - this.radius;
         }
         else
         {
            this.vy += 1.5;
            this.vy *= 0.96;
            this.vx *= 0.96;
            _loc5_ = true;
         }
      }
      this._rotation += Entity.DEG_PER_RAD * this.vx / this.radius;
      if(!_loc5_ && this.vx * this.vx + this.vy * this.vy < 2)
      {
         this.vx = this.vy = 0;
         delete this.onEnterFrame;
      }
   }
   function getMinX()
   {
      return this._x - this.radius;
   }
   function getMaxX()
   {
      return this._x + this.radius;
   }
}
