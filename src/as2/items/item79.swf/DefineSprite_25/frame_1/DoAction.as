btnUse.onRelease = function()
{
   if(_root.desc == "Pyramid1" && _root.camera.scene.char._y < 680)
   {
      _root.camera.scene.useMoonstone();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I don't see any way to\nuse it right here.");
   }
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
