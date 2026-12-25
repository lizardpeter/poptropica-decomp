btnUse.onRelease = function()
{
   if(_root.desc == "School4")
   {
      _root.camera.scene.useStinkBomb();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I don\'t want to\nwaste it here!");
   }
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
