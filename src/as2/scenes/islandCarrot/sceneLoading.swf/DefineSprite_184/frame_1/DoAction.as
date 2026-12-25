id = "hit";
funcName = "enemyHit";
hitSpin = -12;
hitVSpeed = 0;
hitSpeed = 15;
startY = this._y;
bottom = this._y + 260;
velY = 20;
this._rotation = Math.random() * 360;
spin = Math.random() * 8 - 4;
falls = 0;
wait = 0;
onEnterFrame = function()
{
   if(falls == numFalls)
   {
      wait++;
      if(wait > 31)
      {
         wait = 0;
         falls = 0;
      }
   }
   else
   {
      this._y += velY;
      this._rotation += spin;
   }
   if(this._y > bottom)
   {
      falls++;
      this._y = startY;
      this._rotation = Math.random() * 360;
      spin = Math.random() * 8 - 4;
   }
};
