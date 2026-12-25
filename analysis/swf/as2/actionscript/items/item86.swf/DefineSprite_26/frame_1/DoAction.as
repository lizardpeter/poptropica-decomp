btnUse.onRelease = function()
{
   if(_root.desc == "Kaya")
   {
      _root.camera.scene.dropOpuntia();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s nothing to\nuse it with here.");
   }
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
