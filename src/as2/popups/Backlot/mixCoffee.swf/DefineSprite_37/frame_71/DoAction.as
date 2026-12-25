this._parent.swapDepths(this._parent._parent.dep++);
this._parent.slideTo(this._parent.startX, this._parent.startY, 1, "easeOutBack", 0.5, this._parent._parent.doEnd);
this._parent._parent.topMC._alpha = 0;
this._parent.rotateTo(0, 1, "easeOutBack");
this._parent.clr.rotateTo(0, 1, "easeOutBack");
