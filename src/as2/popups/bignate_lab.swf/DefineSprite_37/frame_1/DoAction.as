turning = false;
onRollOver = _root.useArrow;
onPress = function()
{
   turning = true;
};
onRelease = onReleaseOutside = function()
{
   turning = false;
};
onEnterFrame = function()
{
   if(turning)
   {
      delX = _parent._xmouse - this._x;
      delY = _parent._ymouse - this._y;
      rad = Math.atan(delY / delX);
      targetAngle = 180 * rad / 3.141592653589793 + 90;
      if(delX < 0)
      {
         if(delY < 0)
         {
            targetAngle = 0;
         }
         else
         {
            targetAngle = 180;
         }
      }
      this._rotation += (targetAngle - this._rotation) / 4;
   }
   if(this._rotation / 1.8 > _parent.heatGlow._alpha)
   {
      _parent.heatGlow._alpha += 1;
   }
   else if(this._rotation / 1.8 < _parent.heatGlow._alpha)
   {
      _parent.heatGlow._alpha -= 1;
   }
};
