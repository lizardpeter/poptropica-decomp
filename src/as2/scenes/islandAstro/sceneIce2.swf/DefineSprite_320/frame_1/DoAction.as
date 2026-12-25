id = "hit";
var funcName = "platformHit";
friction = slipperyDrag;
startY = this._y;
curY = startY;
startAngle = this._rotation;
this.onEnterFrame = function()
{
   if(_parent.pausedGame == false)
   {
      if(_parent.char.currentHit == this)
      {
         _parent.char.speed += startAngle / 50;
      }
   }
};
