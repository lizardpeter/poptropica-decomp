stop();
btnClose.onRollOver = _root.useArrow;
btnClose.onRelease = function()
{
   _root.camera.scene.winRodeo();
   _root.popupClose.btnClose.onRelease();
};
