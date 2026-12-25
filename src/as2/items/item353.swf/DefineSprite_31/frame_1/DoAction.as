btnUse.onRelease = function()
{
   if(_root.island == "GameShow" && _root.camera.scene.useNickel != undefined)
   {
      _root.camera.scene.useNickel();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "Why would I use it here?");
   }
   _root.closePopup();
};
interactive = true;
