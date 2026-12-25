stop();
this.onEnterFrame = function()
{
   if(this._framesloaded > 0)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
btnClose.onRollOver = _root.useArrow;
btnClose.onRelease = function()
{
   saveNotes();
   _root.unPauseGame();
   _root.camera.scene.decodeFunction();
   this._parent.removeMovieClip();
};
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
