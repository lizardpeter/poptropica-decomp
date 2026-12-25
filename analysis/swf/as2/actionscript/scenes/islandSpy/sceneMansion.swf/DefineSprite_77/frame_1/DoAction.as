id = "hit";
funcName = "enemyHit";
hitSpin = -12;
hitVSpeed = -10;
hitSpeed = 20;
comicSound = "shock";
wave.onEnterFrame = function()
{
   this._y += 20;
   this._alpha -= 10;
   if(this._alpha <= 0)
   {
      this._y = 0;
      this._alpha = 100;
   }
};
onEnterFrame = function()
{
   wait++;
   if(wait > 155)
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
   }
};
