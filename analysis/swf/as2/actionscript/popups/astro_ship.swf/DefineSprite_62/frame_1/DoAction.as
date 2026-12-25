stop();
_parent.wing_guide._height = _parent.body._height - this._height;
_parent.wing_guide._y = - _parent.wing_guide._height;
if(this._y < _parent.wing_guide._y)
{
   this._y = _parent.wing_guide._y;
}
if(this._y > _parent.wing_guide._y + _parent.wing_guide._height)
{
   this._y = _parent.wing_guide._y + _parent.wing_guide._height;
}
