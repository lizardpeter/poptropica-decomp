function chooseTarget()
{
   if(_parent.char.avatar.facialFrame != "laserVision")
   {
      laserAlpha = 100;
   }
}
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
comicSound = "zap";
laserAlpha = 0;
t = Math.random() * 3;
onEnterFrame = function()
{
   if(_parent.char.avatar.facialFrame == "laserVision")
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
         laserShape._yscale = 100 + 40 * Math.sin(t);
      }
   }
   else
   {
      this._alpha = laserAlpha;
      this.id = "hit";
      this._visible = true;
   }
   if(laserAlpha > 0)
   {
      laserAlpha -= 10;
   }
};
