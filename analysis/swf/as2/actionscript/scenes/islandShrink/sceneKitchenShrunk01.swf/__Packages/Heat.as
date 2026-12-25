class Heat extends Entity
{
   var _alpha;
   var _height;
   var _visible;
   var _width;
   var _x;
   var _y;
   var hittable;
   var onEnterFrame;
   var t;
   static var MAX_ALPHA = 80;
   function Heat()
   {
      super();
      this.hittable = false;
      this._visible = false;
   }
   function init()
   {
      super.init();
   }
   function turnOn()
   {
      this.onEnterFrame = this.doOn;
      this._visible = this.hittable = true;
      this._alpha = this.t = 0;
   }
   function turnOff()
   {
      this.onEnterFrame = this.doOff;
   }
   function doHit(char)
   {
      var _loc2_ = char._x - this._x;
      if(_loc2_ < 0 || _loc2_ > this._width)
      {
         return false;
      }
      var _loc3_ = char._y - this._y;
      if(_loc3_ < 0 || _loc3_ > this._height)
      {
         return false;
      }
      if(char.hurting == false)
      {
         _loc2_ -= this._width / 2;
         if(Math.abs(_loc2_) < 4)
         {
            if(_loc2_ < 0)
            {
               _loc2_ = -4;
            }
            else
            {
               _loc2_ = 4;
            }
         }
         char.hitChar(-10,-20,120 / _loc2_,"ouch");
      }
      return false;
   }
   function doOn()
   {
      this._alpha += 1;
      if(this._alpha > MAX_ALPHA)
      {
         this._alpha = MAX_ALPHA;
         delete this.onEnterFrame;
      }
   }
   function doOff()
   {
      this._alpha--;
      if(this._alpha <= 0)
      {
         delete this.onEnterFrame;
         this.hittable = this._visible = false;
      }
   }
}
