id = "hit";
funcName = "enemyHit";
hitSpin = -12;
hitVSpeed = -12;
hitSpeed = 15;
striking = false;
onEnterFrame = function()
{
   delX = _parent.char._x - this._x;
   delY = _parent.char._y - this._y;
   if(delX < 0)
   {
      hit._xscale = -100;
   }
   else
   {
      hit._xscale = 100;
   }
   if(Math.abs(delX) < 150 && Math.abs(delY) < 100 && !striking)
   {
      hit.gotoAndPlay("strike");
      striking = true;
   }
};
