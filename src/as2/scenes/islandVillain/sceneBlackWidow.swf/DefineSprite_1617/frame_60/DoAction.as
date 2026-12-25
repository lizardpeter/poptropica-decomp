stop();
this._parent.removed = true;
this._parent._visible = false;
delete this._parent.onRollOver;
delete this._parent.onPress;
delete this._parent.onEnterFrame;
