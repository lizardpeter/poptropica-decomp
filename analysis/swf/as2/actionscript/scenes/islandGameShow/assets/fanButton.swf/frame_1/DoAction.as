btnTurnOff.onRollOver = _root.useArrow;
btnTurnOff.onRelease = function()
{
   _root.pauseGame();
   _root.camera.scene.sharedContent.removeFan();
};
