btnUse.onRelease = function()
{
   if(_root.camera.scene.useFilmReels != undefined)
   {
      _root.camera.scene.useFilmReels();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I can\'t use these here.");
   }
   _root.closePopup();
};
interactive = true;
