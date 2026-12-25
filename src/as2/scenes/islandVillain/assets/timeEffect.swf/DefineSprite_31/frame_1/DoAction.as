stop();
button.onRollOver = _root.useArrow;
button.onRelease = function()
{
   _root.camera.scene.stopWatchEffect(true);
};
_root.camera.scene.resetStopWatch();
