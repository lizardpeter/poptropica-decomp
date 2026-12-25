this._parent.slideTo(this._parent.startX, this._parent.startY, 1, "easeOutBack", 0.5, this._parent._parent.doEnd);
this._parent.rotateTo(0, 1, "easeOutBack");
this._parent.clr.rotateTo(0, 1, "easeOutBack");
this._parent.swapDepths(this._parent._parent.dep++);
delete this._parent.onRollOver;
this._parent.hasPoured = true;
this._parent._parent.pouring = false;
