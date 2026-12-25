this._alpha = 0;
this.onRollOver = function()
{
   _root.useArrow();
   _parent.showInfo(infoText);
};
this.onRollOut = function()
{
   _parent.info._visible = false;
};
this.onRelease = function()
{
   _root.popup(popupName, true);
};
