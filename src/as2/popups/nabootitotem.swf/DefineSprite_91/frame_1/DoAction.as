this._alpha = 0;
t = Math.random() * 3;
speed = Math.random() * 0.1 + 0.1;
onEnterFrame = function()
{
   if(this._alpha < 10)
   {
      this._alpha += 1;
   }
   t += speed;
   this._xscale = this._yscale = 20 * Math.sin(t) + 80;
   this._rotation += speed * 10;
};
