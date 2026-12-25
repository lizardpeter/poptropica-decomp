velX = 0;
velY = 0;
accelX = 0;
accelY = 0;
targetX = this._x;
targetY = this._y;
startX = this._x;
startY = this._y;
damp = 0.85;
caught = false;
targeting = false;
desc = ["Freezer", 350, 910];
onEnterFrame = function()
{
   charDelY = _parent.char._y - this._y;
   if(_parent.char.charState != "duck" && charDelY > -100)
   {
      targetX = _parent.char._x;
      targetY = _parent.char._y - 170;
      startX = this._x;
      startY = this._y - 100;
      targeting = true;
      head.siren._visible = true;
   }
   else
   {
      targetX = startX;
      targetY = startY;
      targeting = false;
      head.siren._visible = false;
   }
   delX = targetX - this._x;
   delY = targetY - this._y;
   accelX = delX / 100;
   accelY = delY / 100;
   velX += accelX;
   velY += accelY;
   velX *= damp;
   velY *= damp;
   this._x += velX;
   this._y += velY;
   this._rotation = velX * 2;
   if(Math.abs(delX) < 5 && Math.abs(delY) < 5 && Math.abs(velX) < 5 && Math.abs(velY) < 5 && targeting || caught)
   {
      if(!caught)
      {
         delete _parent.char.onEnterFrame;
         _parent.char.avatar.stop();
         caught = true;
         zap.play();
         _parent.char.avatar.FunBrain_so.data.timeWarp = true;
         _root.takeClick._visible = true;
      }
      if(_parent.char.glow.strength < 2)
      {
         _parent.char.glow.strength += 0.1;
         _parent.char.filters = _parent.char.filtersArray;
      }
      else
      {
         _parent.char._alpha -= 10;
         if(_parent.char._alpha <= 0)
         {
            _parent.char.exitRoom(this);
            delete this.onEnterFrame;
         }
      }
   }
};
