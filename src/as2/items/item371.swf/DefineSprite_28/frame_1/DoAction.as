char = _root.camera.scene.char;
if(_root.navBar.emfDetector)
{
   btnUse._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnUse.onRelease = function()
{
   if(_root.island == "Ghost" && _root.camera.scene.useDetector != undefined)
   {
      _root.camera.scene.useDetector();
   }
   else
   {
      _root.camera.scene.sharedContent.useDetector();
   }
   _root.closePopup();
};
btnTakeOff.onRelease = function()
{
   _root.camera.scene.emfDetector = null;
   _root.navBar.emfDetector.removeMovieClip();
   _root.closePopup();
};
interactive = true;
