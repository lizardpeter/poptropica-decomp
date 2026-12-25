function killPopup()
{
   base.popup.removeMovieClip();
}
base = _parent;
cont.parRef = this;
cont.onRelease = function()
{
   this.parRef.base.camera.scene.teleport();
   killPopup();
};
