id = "hit";
funcName = "enemyHit";
hitSpin = -12;
hitVSpeed = -10;
hitSpeed = 15;
onEnterFrame = function()
{
   this._x -= 2;
   if(this._x < -200)
   {
      delete this.onEnterFrame;
      this.id = null;
      this._visible = false;
   }
};
