stop();
_root.useArrow();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
_root.popupBack.btnClose.onRelease = function()
{
   this._visible = false;
   _root.camera.scene.closeNews();
};
