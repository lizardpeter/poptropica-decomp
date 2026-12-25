stop();
onEnterFrame = function()
{
   delX = _parent.char._x - this._x;
   delY = _parent.char._y - this._y;
   if(Math.abs(delX) < 200 && Math.abs(delY) < 100)
   {
      delete onEnterFrame;
      play();
   }
};
