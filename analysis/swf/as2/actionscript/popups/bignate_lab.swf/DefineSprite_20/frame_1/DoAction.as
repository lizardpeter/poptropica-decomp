crossX = 250;
crossY = 130;
leftLimit = 180;
targetRotation = 0;
maxR = 55;
curR = maxR;
r = 40;
startX = this._x;
startY = this._y;
maxRotation = -80;
setColor = new Color(liquid);
setColor.setRGB(dropColor);
onPress = function()
{
   holding = true;
   _parent.dropColor = dropColor;
   _parent.setHex();
};
onRelease = onReleaseOutside = function()
{
   holding = false;
   _parent.pouring = false;
};
onEnterFrame = function()
{
   if(holding)
   {
      targetX = _parent._xmouse;
      if(targetX < leftLimit)
      {
         targetX = leftLimit;
      }
      targetY = _parent._ymouse;
      if(_parent._xmouse < crossX)
      {
         if(targetY > crossY - 5)
         {
            targetY = crossY - 5;
         }
      }
      if(this._x < crossX && this._y < crossY)
      {
         targetRotation = maxRotation * (this._x - crossX) / (leftLimit - crossX);
         if(targetRotation < maxRotation)
         {
            targetRotation = maxRotation;
         }
      }
      else
      {
         targetRotation = 0;
      }
   }
   else
   {
      targetX = startX;
      targetY = startY;
      targetRotation = 0;
   }
   this._x += (targetX - this._x) / 4;
   this._y += (targetY - this._y) / 4;
   this._rotation += (targetRotation - this._rotation) / 4;
   liquid._rotation = - this._rotation;
   if(holding)
   {
      if(this._rotation < -75)
      {
         radians = 3.141592653589793 * (this._rotation + 85) / 180;
         pourY = this._y - 52 * Math.sin(radians);
         _parent.spout._y = pourY;
         if(!_parent.pouring)
         {
            _parent.spout.wait = 5;
         }
         _parent.pouring = true;
      }
      else
      {
         _parent.pouring = false;
      }
   }
};
