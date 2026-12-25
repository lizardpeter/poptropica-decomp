class SaltShaker extends Mover
{
   var _height;
   var _width;
   var _x;
   var _y;
   var curHit;
   var hitResult;
   var hittable;
   var onEnterFrame;
   var onSpatula;
   var spatula;
   var vx;
   var vy;
   var xmin = 1498;
   var xmax = 2173;
   function SaltShaker()
   {
      super();
      this.hittable = true;
      this.onSpatula = false;
      this.xmin += this._width / 2;
      this.xmax -= this._width / 2;
   }
   function init()
   {
      super.init();
      this.vx = this.vy = 0;
      this.hitResult = {};
      this.spatula = Entity.CurScene.spatula;
   }
   function doHit(char)
   {
      var _loc2_ = char._x - this._x;
      if(Math.abs(_loc2_) > this._width / 2)
      {
         return false;
      }
      var _loc4_ = char._y - this._y;
      if(_loc4_ > 0.8 * char._height || _loc4_ < (- this._height) / 2)
      {
         return false;
      }
      if(Math.abs(_loc2_) < 8)
      {
         if(_loc2_ == 0)
         {
            _loc2_ = 1;
         }
         _loc2_ *= 8 / _loc2_;
      }
      if(_loc2_ < 0)
      {
         char.pushRight = true;
      }
      else
      {
         char.pushLeft = true;
      }
      char.speed *= 0.7;
      _loc2_ = 40 / _loc2_;
      if(this.curHit != null)
      {
         this.vx -= _loc2_ * this.curHit.cos;
         this.vy -= _loc2_ * this.curHit.sin;
      }
      else
      {
         this.vx -= _loc2_;
      }
      this.onEnterFrame = this.doMove;
   }
   function doFall()
   {
   }
   function hitObjs()
   {
      var _loc2_ = Entity.CurScene.spatulaBack;
      var _loc4_ = false;
      this.curHit = null;
      this._y += this.vy;
      this._x += this.vx;
      var _loc3_;
      if(_loc2_.baseHit(this,30,this.hitResult) == true)
      {
         _loc3_ = this.vy;
         this._x += this.hitResult.dx;
         this._y += this.hitResult.dy;
         this.vx += this.vx + 1 * this.hitResult.fx;
         this.vy += this.vy + 1 * this.hitResult.fy;
         this.vx *= 0.2;
         this.vy *= 0.2;
         this.spatula.getForces(this._x,this._y,this.hitResult);
         if(this.hitResult.fy < 0)
         {
            this.vy += 5 * this.hitResult.fy;
         }
         this.curHit = _loc2_;
         if(this.onSpatula == false)
         {
            this.onSpatula = true;
            if(this.spatula._rotation > 2)
            {
               this.spatula.omega -= 0.6 * _loc3_;
            }
         }
      }
      else
      {
         this.onSpatula = false;
         _loc2_ = Entity.CurScene.spatPlat;
         if(_loc2_.baseHit(this,30,this.hitResult) == true)
         {
            this._x += this.hitResult.dx;
            this._y += this.hitResult.dy;
            this.vx += 1.2 * this.hitResult.fx;
            this.vy += 1.2 * this.hitResult.fy;
            this.vx *= 0.5;
            this.vy *= 0.5;
            this.curHit = _loc2_;
         }
      }
      if(this.curHit == null)
      {
         this.vy = 0.9 * (this.vy + 1.5);
         this.vx *= 0.9;
      }
      if(Math.abs(this.vx) < 1)
      {
         this.vx = 0;
      }
      if(Math.abs(this.vy) < 1)
      {
         this.vy = 0;
      }
   }
   function doMove()
   {
      this.hitObjs();
      this.updateCells();
      if(this._x < this.xmin)
      {
         this._x = this.xmin;
      }
      else if(this._x > this.xmax)
      {
         this._x = this.xmax;
      }
   }
   function getMinX()
   {
      return this._x - this._width / 2;
   }
   function getMaxX()
   {
      return this._x + this._width / 2;
   }
}
