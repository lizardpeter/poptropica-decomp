function init()
{
   function moveLeg()
   {
      this.t += - Math.abs(Math.cos(t));
      this._x = this.bx + 2 * Math.cos(this.t);
      this._y = this.by + 2 * Math.sin(this.t);
   }
   bx = _X - 40;
   v = 0;
   t = 0;
   bScale = _xscale;
   onEnterFrame = function()
   {
      if(Math.random() * 10 < 1)
      {
         play();
      }
      t += 0.05;
      _X = bx - 20 * Math.sin(t);
      if(Math.cos(t) >= 0)
      {
         _xscale = bScale;
      }
      else
      {
         _xscale = - bScale;
      }
   };
   leg1.t = 0;
   leg2.t = 1.5707963267948966;
   leg1.bx = leg1._x;
   leg1.by = leg1._y;
   leg2.bx = leg2._x;
   leg2.by = leg2._y;
   leg1.onEnterFrame = leg2.onEnterFrame = moveLeg;
}
stop();
