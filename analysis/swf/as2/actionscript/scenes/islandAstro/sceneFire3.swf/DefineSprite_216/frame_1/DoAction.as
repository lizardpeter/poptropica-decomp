var char = _parent._parent._parent.char;
this.onEnterFrame = function()
{
   var _loc4_ = char._x - (_parent._parent._x + _parent._x + this._x);
   var _loc3_ = char._y - (_parent._parent._y + _parent._y + this._y);
   this._rotation = 57.29577951308232 * Math.atan2(- _loc4_,_loc3_);
};
