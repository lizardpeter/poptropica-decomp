btnUse.onRelease = function()
{
   if(_root.desc == "Castle1")
   {
      _root.camera.scene.useRope();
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
