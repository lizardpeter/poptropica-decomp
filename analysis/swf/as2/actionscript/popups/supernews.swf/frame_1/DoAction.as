stop();
_root.useArrow();
this.onEnterFrame = function()
{
   if(this._framesloaded > 0)
   {
      play();
      delete this.onEnterFrame;
   }
};
btnClose.onRelease = function()
{
   _root.camera.scene.char.exitRoom(exitClip);
};
bg.onRollOver = function()
{
};
