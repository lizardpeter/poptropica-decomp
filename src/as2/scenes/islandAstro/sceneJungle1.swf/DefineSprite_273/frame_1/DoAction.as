startY = this._y;
downY = startY + 75;
launching = false;
onEnterFrame = function()
{
   if(_parent.char.currentHit == jp && !launching)
   {
      if(this._y < downY)
      {
         this._y += 2;
      }
      else
      {
         launching = true;
         _parent.char.ground = _parent.baseGround;
         _parent.char.jumping = true;
         _parent.char.charState = "jump";
         if(Math.abs(_parent.char.spin) > 0)
         {
            _parent.char.avatar.gotoAndStop("spinning");
         }
         else
         {
            _parent.char.avatar.gotoAndPlay("falling");
         }
         _parent.char.vSpeed = -40;
      }
   }
   else if(this._y > startY + 1)
   {
      this._y += (startY - this._y) / 2;
   }
   else
   {
      this._y = startY;
      launching = false;
   }
   jp._y = this._y;
};
