this.setMask(_parent.cartMask);
vSpeed = 0;
maxVSpeed = 6;
vAccel = -1;
downLimit = this._y + 100;
upLimit = this._y - 400;
onEnterFrame = function()
{
   if(Math.abs(vSpeed + vAccel) < maxVSpeed)
   {
      vSpeed += vAccel;
   }
   this._y = _parent.cartHit._y += vSpeed;
   if(this._y > downLimit)
   {
      vAccel = -1;
   }
   else if(this._y < upLimit)
   {
      vAccel = 1;
   }
};
