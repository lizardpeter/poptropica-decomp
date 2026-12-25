stop();
_parent.window_guide._y = this._height - 400;
_parent.window_guide._height = 366 - this._height;
if(this._y < _parent.window_guide._y)
{
   this._y = _parent.window_guide._y;
}
if(this._y > _parent.window_guide._y + _parent.window_guide._height)
{
   this._y = _parent.window_guide._y + _parent.window_guide._height;
}
