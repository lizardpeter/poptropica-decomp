lines.onEnterFrame = function()
{
   this._y -= 10;
   if(this._y < -500)
   {
      this._y = 250;
   }
};
