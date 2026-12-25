function shake()
{
   if(wait < 30)
   {
      wait++;
      t += 1.5;
      this._x = startX + 2 * Math.sin(t);
   }
   else
   {
      onEnterFrame = fall;
   }
}
function fall()
{
   if(velY < 30)
   {
      velY += 1.5;
   }
   this._y += velY;
   if(this._y > _parent.downLimit)
   {
      delete this.onEnterFrame;
      this._visible = false;
      id = null;
   }
}
id = "hit";
funcName = "enemyHit";
hitSpin = -12;
hitVSpeed = -10;
hitSpeed = 10;
comicSound = "whack";
startX = this._x;
wait = 0;
t = 0;
velY = 0;
onEnterFrame = function()
{
   if(_parent.char.currentHit == triggerClip)
   {
      onEnterFrame = shake;
   }
};
