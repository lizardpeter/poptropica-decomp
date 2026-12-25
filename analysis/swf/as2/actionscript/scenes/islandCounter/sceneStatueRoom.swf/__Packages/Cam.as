class Cam extends MovieClip
{
   var lens;
   var maxA;
   var minA;
   var onEnterFrame;
   var r;
   var t;
   var xlens;
   var ylens;
   function Cam()
   {
      super();
      this.t = 0;
   }
   function init(min, max, startR)
   {
      this.minA = min;
      this.maxA = max;
      this.xlens = this._xscale <= 0 ? - this.lens._x : this.lens._x;
      this.ylens = this.lens._y;
      this._rotation = this.minA;
      this.r = startR;
      this.onEnterFrame = this.goUp;
   }
   function wait()
   {
      this.t += 1;
      if(this.t >= 31)
      {
         this.t = 0;
         if(this.r <= 0)
         {
            this.onEnterFrame = this.goUp;
         }
         else
         {
            this.onEnterFrame = this.goDown;
         }
      }
   }
   function goUp()
   {
      this.r += 0.01;
      this._rotation = this.minA + this.maxA * Math.sin(this.r);
      if(this.r >= 1.5707963267948966)
      {
         this.onEnterFrame = this.wait;
      }
   }
   function goDown()
   {
      this.r -= 0.01;
      this._rotation = this.minA + this.maxA * Math.sin(this.r);
      if(this.r <= 0)
      {
         this.onEnterFrame = this.wait;
      }
   }
}
