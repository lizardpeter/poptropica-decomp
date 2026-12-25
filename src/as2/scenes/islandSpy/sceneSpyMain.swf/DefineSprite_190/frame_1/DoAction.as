function startLaser(clip)
{
   this._visible = true;
   this._x = clip._x;
   this._y = clip._y;
   this.onEnterFrame = function()
   {
      this._x = clip._x + Math.random() * 4 - 2;
      spark._xscale = spark._yscale = Math.random() * 20 + 80;
      spark._alpha = Math.random() * 25 + 75;
      spark._rotation = Math.random() * 90;
      wait++;
      if(wait > 15)
      {
         delete this.onEnterFrame;
         this._visible = false;
         wait = 0;
      }
   };
}
this._visible = false;
wait = 0;
