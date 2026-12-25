_root.convertToBitmap(bg, false);
bg.onEnterFrame = function()
{
   dx = 320 - _xmouse;
   dy = 240 - _ymouse;
   this._x += dx / 20;
   this._y += dy / 20;
   if(this._x > -10)
   {
      this._x = -10;
   }
   else if(this._x < -90)
   {
      this._x = -90;
   }
   if(this._y > 0)
   {
      this._y = 0;
   }
   else if(this._y < -85)
   {
      this._y = -85;
   }
};
