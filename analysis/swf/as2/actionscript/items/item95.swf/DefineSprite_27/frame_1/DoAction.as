btnUse.onRelease = function()
{
   if(_root.desc == "Playground")
   {
      _root.camera.scene.useTreat();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"They don\'t look that\nappetizing to me.");
   }
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
