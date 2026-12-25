btnUse.onRelease = function()
{
   if(_root.island == "Vampire" && _root.camera.scene.useVampireNovel != undefined)
   {
      _root.camera.scene.useVampireNovel();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"Katya must have\ndropped this. There\'s\nno time to lose!");
   }
   _root.closePopup();
};
interactive = true;
