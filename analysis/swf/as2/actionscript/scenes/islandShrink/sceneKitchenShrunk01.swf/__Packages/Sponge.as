class Sponge extends Mover
{
   var _width;
   var _x;
   var _y;
   var halfw;
   var hittable;
   var onEnterFrame;
   var vx;
   function Sponge()
   {
      super();
      this.halfw = this._width / 2;
      this.hittable = true;
      this.vx = 0;
   }
   function init()
   {
      super.init();
   }
   function doHit(char)
   {
      var _loc4_ = char._y - this._y;
      if(_loc4_ < 0 || _loc4_ > char._height)
      {
         return false;
      }
      var _loc3_ = char._x - (this._x + this.halfw);
      if(Math.abs(_loc3_) > this.halfw + char._width / 4)
      {
         return false;
      }
      if(_loc4_ < char.maxVSpeed && Math.abs(_loc3_) < this.halfw && char.vSpeed >= 0)
      {
         char._y = this._y;
         Entity.CurHit = char.currentHit = this;
         return true;
      }
      if(_loc3_ * char.speed >= 0)
      {
         return false;
      }
      if(_loc3_ > 0)
      {
         char._x = this._x + this._width + char._width / 4;
      }
      else
      {
         char._x = this._x - char._width / 4;
      }
      char.speed *= 0.8;
      if(_loc3_ <= 0)
      {
         char.pushRight = true;
         if(_loc3_ > -1)
         {
            _loc3_ = -1;
         }
      }
      else if(_loc3_ > 0)
      {
         char.pushLeft = true;
      }
      this.vx -= 2 * (this.halfw / _loc3_);
      if(this.onEnterFrame == null)
      {
         this.onEnterFrame = this.doMove;
      }
      return false;
   }
   function doMove()
   {
      this._x += this.vx;
      if(this._x + this._width > Entity.CurScene.rightLimit)
      {
         this._x = Entity.CurScene.rightLimit - this._width;
      }
      else if(this._x < 0)
      {
         this._x = 0;
      }
      this.vx *= 0.8;
      this.updateCells();
      if(Math.abs(this.vx) < 0.5)
      {
         this.vx = 0;
         delete this.onEnterFrame;
      }
   }
}
