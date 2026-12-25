btnUse.onRelease = function()
{
   if(_root.desc == "Puffin" && _root.camera.scene.char._y < 650)
   {
      _root.camera.scene.useLobster();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's nothing to do\nwith it right here.");
   }
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
