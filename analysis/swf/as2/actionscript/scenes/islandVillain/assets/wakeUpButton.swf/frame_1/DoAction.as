btnWakeUp.onRollOver = function()
{
   _root.useArrow();
   this._alpha = 100;
};
btnWakeUp.onRollOut = function()
{
   this._alpha = 50;
};
btnWakeUp.onRelease = function()
{
   this._visible = false;
   _root.camera.scene.sharedContent.startWakeEffect();
};
