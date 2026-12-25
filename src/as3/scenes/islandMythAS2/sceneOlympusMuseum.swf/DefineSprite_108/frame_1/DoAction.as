function targetFunction()
{
   _root.manualSay(_parent.char, infoText);
}
if(dx)
{
   this._x += dx;
   hit._x -= dx * 100 / this._xscale;
}
if(dy)
{
   this._y += dy;
   hit._y -= dy * 100 / this._yscale;
}
onRollOver = _root.useArrow;
onRelease = function()
{
   _parent.char.clickClipTarget(this);
};
this._alpha = 0;
