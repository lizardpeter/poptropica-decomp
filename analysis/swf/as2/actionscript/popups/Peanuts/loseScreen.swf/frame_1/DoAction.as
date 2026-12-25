function init()
{
   btnRetry.onRelease = function()
   {
      _root.camera.scene.doRetry();
   };
   btnQuit.onRelease = function()
   {
      _root.camera.scene.doQuit();
   };
}
bg.onRollOver = _root.useArrow;
_root.useArrow();
stop();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      gotoAndStop(_root.loseScreenFrame);
      delete this.onEnterFrame;
   }
};
