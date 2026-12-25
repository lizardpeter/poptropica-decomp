class SnowPile extends ForeObject
{
   var _height;
   var _parent;
   var _width;
   var _x;
   var _y;
   var hittable;
   var onEnterFrame;
   var parts;
   var removeMovieClip;
   var sled;
   var sym;
   var vx;
   function SnowPile()
   {
      super();
      this.sym = "SnowPile";
   }
   function init()
   {
      this.onEnterFrame = this.testHit;
      this.sled = this._parent.sled;
      this.hittable = true;
   }
   function testHit()
   {
      this._x -= this.sled.vx;
      this._y -= this.sled.vy;
      if(this.hittable != true)
      {
         return undefined;
      }
      if(this.sled._x < this._x || this.sled._x > this._x + this._width)
      {
         return undefined;
      }
      if(this.sled._y + this._height < this._y)
      {
         return undefined;
      }
      var _loc3_ = 0;
      var _loc2_ = this["s" + _loc3_];
      this.parts = [];
      this.vx = this.sled.vx;
      while(_loc2_ != null)
      {
         this.parts[_loc3_] = _loc2_;
         _loc2_.vx = 10 + 20 * Math.random();
         _loc2_.vy = -2 - 8 * Math.random();
         _loc3_ = _loc3_ + 1;
         _loc2_ = this["s" + _loc3_];
      }
      this.onEnterFrame = this.moveParts;
      return undefined;
   }
   function moveParts()
   {
      var _loc2_;
      var _loc4_ = this.parts.length - 1;
      this._x += this.vx - this.sled.vx;
      this._y -= this.sled.vy;
      this.vx *= 0.6;
      var _loc3_ = _loc4_;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.parts[_loc3_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         _loc2_._rotation += _loc2_.vx / 2;
         _loc2_.vy += 1.5;
         if(_loc2_._y > 10)
         {
            this.parts[_loc3_] = this.parts[_loc4_];
            this.parts.length = _loc4_ -= 1;
         }
         _loc3_ = _loc3_ - 1;
      }
      if(this._x + this._width < -400)
      {
         this.removeMovieClip();
      }
      if(_loc4_ < 0)
      {
         this.vx = 0;
      }
   }
}
