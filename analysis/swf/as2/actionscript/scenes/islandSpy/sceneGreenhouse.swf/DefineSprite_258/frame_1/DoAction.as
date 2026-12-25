id = "hit";
funcName = "enemyHit";
hitSpin = -12;
hitVSpeed = -15;
hitSpeed = 15;
comicSound = "chomp";
onEnterFrame = function()
{
   delX = _parent.char._x - this._x;
   delY = _parent.char._y - this._y;
   if(Math.abs(delX) < 170 && delY > -100 && delY < 50 && this._currentframe < 52)
   {
      gotoAndStop("bite");
      play();
   }
   if(delX > 0)
   {
      this._xscale = -100;
   }
   else
   {
      this._xscale = 100;
   }
};
