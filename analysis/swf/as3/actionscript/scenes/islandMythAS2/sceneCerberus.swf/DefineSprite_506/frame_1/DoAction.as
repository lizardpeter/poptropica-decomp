id = "hit";
var funcName = "platformHit";
friction = baseDrag;
startY = this._y;
curY = startY;
this.onEnterFrame = function()
{
   if(_parent.pausedGame == false)
   {
      i += 0.1308996938995747;
      this._y = visClip._y = curY + 2 * Math.sin(i);
      this._rotation = visClip._rotation = 2 * Math.cos(i);
      if(_parent.char.currentHit == this)
      {
         curY += (startY + 20 - this._y) / 4;
      }
      else
      {
         curY += (startY - this._y) / 8;
      }
   }
};
