this.onEnterFrame = function()
{
   var _loc3_ = this._parent._x + this._x;
   var _loc2_ = this._parent._y + this._y;
   var _loc5_ = this._parent._parent.char._x - _loc3_;
   var _loc4_ = this._parent._parent.char._y - _loc2_;
   this._rotation = 57.29577951308232 * Math.atan2(-_loc5_, _loc4_);
};
