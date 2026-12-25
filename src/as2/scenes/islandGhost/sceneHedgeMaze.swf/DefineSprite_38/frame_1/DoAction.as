_alpha = 0;
onEnterFrame = function()
{
   if(Math.abs(this._xmouse) < 80 && this._ymouse < 0)
   {
      if(this._alpha < 100)
      {
         this._alpha += 10;
      }
   }
   else if(this._alpha > 0)
   {
      this._alpha -= 10;
   }
};
