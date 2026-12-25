btnUse.onRelease = function()
{
   if(_root.desc == "Mordred")
   {
      _root.camera.scene.useCoin();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s nothing to\ndo with it here.");
   }
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
