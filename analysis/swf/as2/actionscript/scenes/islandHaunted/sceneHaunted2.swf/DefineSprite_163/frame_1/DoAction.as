onEnterFrame = function()
{
   if(_parent.panChar == _parent.char)
   {
      this._x = _parent.char._x;
      this._y = _parent.char._y - 50;
   }
   else
   {
      this._x = - _root.camera._x + 320;
      this._y = - _root.camera._y + 240;
   }
};
onEnterFrame();
