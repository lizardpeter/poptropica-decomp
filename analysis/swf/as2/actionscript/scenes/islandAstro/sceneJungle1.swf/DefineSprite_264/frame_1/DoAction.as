id = "hit";
funcName = "enemyHit";
hitSpin = -8;
hitVSpeed = 0;
hitSpeed = 10;
comicSound = "shock";
i = 1;
while(i <= 5)
{
   p = this["p" + i];
   p.t = i;
   p.startY = p._y;
   p.onEnterFrame = function()
   {
      this.t += 0.15;
      this._y = this.startY + 10 * Math.sin(this.t);
      this._rotation = 15 * Math.cos(this.t);
   };
   i++;
}
