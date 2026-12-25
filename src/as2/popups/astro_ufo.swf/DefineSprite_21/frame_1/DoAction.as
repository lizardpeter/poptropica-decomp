function getAngle()
{
   delX = _parent._xmouse - this._x;
   delY = _parent._ymouse - this._y;
   radians = Math.atan(delY / delX);
   if(delX > 0)
   {
      radians += 3.141592653589793;
   }
   angle = 180 * radians / 3.141592653589793;
   return angle;
}
onPress = function()
{
   _parent.flashing = false;
   offset = this._rotation - getAngle();
   onEnterFrame = function()
   {
      this._rotation = getAngle() + offset;
      newAngle = this._rotation;
      if(newAngle < 0)
      {
         newAngle += 360;
      }
      val = Math.floor(100 * newAngle / 360);
      this.fldClip.fld.text = val;
   };
};
onRelease = onReleaseOutside = function()
{
   delete onEnterFrame;
};
