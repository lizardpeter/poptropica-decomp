stop();
this.onEnterFrame = function()
{
   if(!_parent.pausedGame)
   {
      this._x += (_parent.char._x - this._x) / 4;
      this._y += (_parent.char._y - 50 - this._y) / 4;
   }
};
