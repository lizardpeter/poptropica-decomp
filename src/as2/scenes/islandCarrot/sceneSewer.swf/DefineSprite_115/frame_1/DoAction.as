targetAngle = this._rotation;
onEnterFrame = function()
{
   wait++;
   if(wait > maxWait2)
   {
      targetAngle = 0;
      wait = 0;
      visClip.id = "hit";
   }
   else if(wait > maxWait1)
   {
      targetAngle = -90;
      visClip.id = null;
      if(_parent.char.currentHit == visClip)
      {
         _parent.char.ground = _parent.baseGround;
         _parent.char.currentHit = null;
      }
   }
   this._rotation += (targetAngle - this._rotation) / 4;
};
