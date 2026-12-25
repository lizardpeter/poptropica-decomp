bY = this._y;
t = 0;
onEnterFrame = function()
{
   t += 0.05;
   this._y = _parent.liftHit._y = bY + 50 * Math.sin(t);
   _parent.liftShadow._xscale = _parent.liftShadow._yscale = 30 * Math.sin(t) + 70;
};
