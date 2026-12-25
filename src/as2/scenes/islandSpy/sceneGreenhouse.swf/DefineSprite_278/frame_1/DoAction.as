startY = this._y;
onEnterFrame = function()
{
   if(this.hit.hitTest(_parent.char.coordinates.x, _parent.char.coordinates.y, true) && !launching)
   {
      launching = true;
      play();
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
      _parent.char.vSpeed = charLaunch;
   }
   if(this.hit.hitTest(_parent.bomb.coordinates.x, _parent.bomb.coordinates.y, true) && !launching)
   {
      launching = true;
      play();
      _parent.bomb.ground = _parent.baseGround;
      _parent.bomb.vSpeed = bombLaunch;
   }
};
