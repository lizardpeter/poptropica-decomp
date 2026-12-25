function closeGame()
{
   sceneNate._visible = false;
   sceneNate._x = sceneNate.targetX = 1000;
   sceneNate._y = sceneNate.targetY = 1700;
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
}
stop();
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("target");
};
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
btnClose.onRelease = function()
{
   closeGame();
};
btnClose.onRollOver = _root.useArrow;
sceneNate = _root.camera.scene.nate;
