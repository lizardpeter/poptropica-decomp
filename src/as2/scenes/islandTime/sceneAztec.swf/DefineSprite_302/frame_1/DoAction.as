baseY = this._y;
t = 0;
offset = 0;
shadBaseY = shad._y;
onRollOver = _root.useArrow;
onRelease = function()
{
   _root.popupText = popupText;
   _root.popupLink = popupLink;
   _root.popup("info/" + popupName + ".swf", true);
};
onEnterFrame = function()
{
   t += 0.1;
   offset = 10 * Math.sin(t);
   this._y = baseY + offset;
   shad._y = shadBaseY - offset;
   shad._xscale = shad._yscale = 100 + offset * 2;
};
