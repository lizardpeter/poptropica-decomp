scene = _parent._parent._parent;
copy = scene.attachMovie("PlatformHit", "duplicateHit" + scene.getNextHighestDepth(), scene.getNextHighestDepth());
copy._x = _parent._x + this._x;
copy._y = _parent._y + this._y;
copy._rotation = this._rotation;
copy._xscale = this._xscale;
copy._yscale = this._yscale;
copy._alpha = 0;
