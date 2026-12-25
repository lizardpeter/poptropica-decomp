i = 1;
while(i <= 5)
{
   p = this["p" + i];
   p.velX = p._x;
   p.velY = p._y + 30;
   p.onEnterFrame = function()
   {
      this._xscale = this._yscale -= 10;
      this._x += this.velX;
      this._y += this.velY;
      if(this._xscale < 0)
      {
         this._visible = false;
      }
   };
   i++;
}
