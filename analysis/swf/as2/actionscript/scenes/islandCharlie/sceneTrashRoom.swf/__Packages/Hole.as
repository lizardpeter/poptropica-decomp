class Hole extends MovieClip
{
   var blocker;
   var onEnterFrame;
   var blocked = false;
   var t = 0;
   function Hole()
   {
      super();
      this._visible = false;
   }
   function testHit(g)
   {
      var _loc4_ = g._x - this._x;
      if(_loc4_ > 0.3 * this._width)
      {
         return false;
      }
      var _loc3_ = g._y + g.radius - this._y;
      if(Math.abs(_loc3_) > 4)
      {
         return false;
      }
      this.blocked = true;
      this.blocker = g;
      delete g.onEnterFrame;
      this.onEnterFrame = this.snapTo;
      return true;
   }
   function snapTo()
   {
      var _loc3_ = this._x - this.blocker._x;
      var _loc2_ = this._y - (this.blocker._y + this.blocker.radius);
      if(Math.abs(_loc3_) <= 1)
      {
         this.blocker._x = this._x;
         _loc3_ = 0;
      }
      else
      {
         this.blocker._x += _loc3_ / 4;
      }
      if(Math.abs(_loc2_) <= 1)
      {
         this.blocker._y = this._y - this.blocker.radius;
         _loc2_ = 0;
      }
      else
      {
         this.blocker._y += _loc2_ / 4;
      }
      if(_loc3_ == 0 && _loc2_ == 0)
      {
         delete this.onEnterFrame;
      }
   }
   function doShake()
   {
      this.onEnterFrame = this.shake;
      this.t = 20;
   }
   function shake()
   {
      if(this.t-- <= 0)
      {
         this.blocker._x = this._x;
         this.blocker._y = this._y - this.blocker.radius;
         delete this.onEnterFrame;
         this.blocker._rotation = 0;
         return undefined;
      }
      this.blocker._x = this._x - 2 + 4 * Math.random();
      this.blocker._rotation = -1 + 2 * Math.random();
   }
}
