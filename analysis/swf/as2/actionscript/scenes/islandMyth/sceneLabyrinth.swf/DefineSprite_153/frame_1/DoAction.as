targetScale = 100;
onEnterFrame = function()
{
   if(Math.abs(_parent.speed) > 1)
   {
      if(Math.abs(targetScale - this._xscale) < 1)
      {
         targetScale = Math.random() * 100 + 50;
      }
   }
   else
   {
      targetScale = 100;
   }
   this._xscale += (targetScale - this._xscale) / 2;
};
