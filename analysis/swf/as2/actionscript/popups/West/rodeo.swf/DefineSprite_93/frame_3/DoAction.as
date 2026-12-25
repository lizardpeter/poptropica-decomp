stop();
btnClose.onRollOver = _root.useArrow;
btnClose.onRelease = function()
{
   _root.camera.scene.loseRodeo();
   _root.popupClose.btnClose.onRelease();
};
btnRetry.onRollOver = _root.useArrow;
btnRetry.onRelease = function()
{
   _parent.play();
};
