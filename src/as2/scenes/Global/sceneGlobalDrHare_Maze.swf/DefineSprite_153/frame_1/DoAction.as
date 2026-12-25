id = "hit";
funcName = "enemyHit";
hitSpin = -12;
if(this._rotation == 0)
{
   hitVSpeed = 10;
   hitSpeed = 0;
}
else
{
   hitVSpeed = 0;
   hitSpeed = 10;
}
comicSound = "shock";
laserAlpha = 0;
t = Math.random() * 3;
onEnterFrame = function()
{
   this._alpha = 100;
   wait++;
   if(wait > 93)
   {
      wait = 0;
   }
   else if(wait > 62)
   {
      this.id = null;
      this._visible = false;
   }
   else
   {
      this.id = "hit";
      this._visible = true;
      t += 0.2;
      laserShape._yscale = Math.random() * 200 - 100;
   }
};
