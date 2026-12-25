btnUse.onRelease = function()
{
   if(_root.desc == "Castle4")
   {
      _root.camera.scene.useCheese();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I don't see any reason\nto use that here.");
   }
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
