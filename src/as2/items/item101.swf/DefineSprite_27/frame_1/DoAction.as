btnUse.onRelease = function()
{
   if(_root.desc == "School1" && _root.camera.scene.char._y < 1200)
   {
      _root.camera.scene.useClapper();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's nothing to\ndo with it here.");
   }
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
