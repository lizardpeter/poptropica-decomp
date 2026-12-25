velY = 0;
started = false;
wait = 0;
bgOver.setMask(burnsMask);
onEnterFrame = function()
{
   xPos = _parent.pen._x - this._x;
   yPos = _parent.pen._y - this._y;
   if(_parent.burning && Math.abs(xPos) < 14 && Math.abs(yPos) < 160)
   {
      dot = burns.attachMovie("Dot", "dot" + burns.getNextHighestDepth(), burns.getNextHighestDepth());
      dotMask = burnsMask.attachMovie("Dot", "dot" + burnsMask.getNextHighestDepth(), burnsMask.getNextHighestDepth());
      dot._x = dotMask._x = xPos;
      dot._y = dotMask._y = yPos;
      dot._rotation = dotMask._rotation = Math.random() * 360;
      dot._xscale = dot._yscale = Math.random() * 50 + 100;
      dotMask._xscale = dotMask._yscale = dot._xscale - 50;
      dot._alpha = 100;
      dot.wait = dotMask.wait = 0;
      dot.scaleAccel = dotMask.scaleAccel = 10;
      dot.onEnterFrame = dotMask.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 50)
         {
            this.scaleAccel -= 0.5;
            if(this.scaleAccel <= 0)
            {
               delete this.onEnterFrame;
               this.cacheAsBitmap = true;
            }
         }
         this._xscale = this._yscale += this.scaleAccel;
      };
      if(!started)
      {
         started = true;
      }
   }
   if(started)
   {
      wait++;
      if(wait > 70)
      {
         onEnterFrame = function()
         {
            velY += 1;
            bar._y = burnsMask._y = burns._y += velY;
            if(bar._y > 340)
            {
               delete onEnterFrame;
               _parent.addScore();
            }
         };
      }
   }
};
