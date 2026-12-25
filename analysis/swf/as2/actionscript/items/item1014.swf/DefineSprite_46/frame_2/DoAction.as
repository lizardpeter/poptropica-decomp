stop();
btnYes.onRelease = function()
{
   _root.camera.scene.char.avatar.resetIslandData(_parent.island);
};
btnNo.onRelease = function()
{
   this._parent.gotoAndStop(1);
};
btnCover.useHandCursor = false;
