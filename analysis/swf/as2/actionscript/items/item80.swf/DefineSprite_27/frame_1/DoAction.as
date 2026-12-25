btnUse.onRelease = function()
{
   if(_root.desc == "Kaya")
   {
      _root.camera.scene.digHole();
   }
   else if(_root.desc == "Pyramid1")
   {
      _root.manualSay(_root.camera.scene.char,"I think they\'ve got\nit under control.");
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s no reason\nto dig here.");
   }
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
