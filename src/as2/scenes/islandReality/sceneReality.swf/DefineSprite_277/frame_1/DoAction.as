this._alpha = 0;
showing = false;
_root.trc("frame");
onEnterFrame = function()
{
   this._x += (_parent._xmouse - this._x) / 4;
   this._y += (_parent._ymouse - this._y) / 4;
   if(!showing && this._alpha > 0)
   {
      this._alpha -= 20;
   }
   else if(showing && this._alpha < 100)
   {
      this._alpha += 20;
   }
};
