stop();
t = 0;
this._x = this.startX;
this._y = this.startY - 60;
this.speed = 0;
this.currentHit = null;
this._xscale = this._yscale = 10;
this.onEnterFrame = function()
{
   t += 0.1;
   this._x = startX + 5 * Math.sin(t);
   this._xscale = this._yscale += (100 - this._xscale) / 4;
   this._y += (startY - this._y) / 4;
};
this.onRollOver = _root.useArrow;
this.onRelease = function()
{
   this._xscale = this._yscale = 100;
   this._y = startY;
   delete this.onRollOver;
   delete this.onRelease;
   this.vSpeed = -5;
   this.ground = _parent.baseGround;
   this.onEnterFrame = function()
   {
      movement();
      hitTests();
   };
   this.fuse.startFuse();
};
