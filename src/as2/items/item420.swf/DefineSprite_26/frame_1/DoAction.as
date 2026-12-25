btnUse.onRelease = function()
{
   if(_root.island == "Vampire" && _root.camera.scene.useLog != undefined)
   {
      _root.camera.scene.useLog();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I can't use this here.");
   }
   _root.closePopup();
};
interactive = true;
