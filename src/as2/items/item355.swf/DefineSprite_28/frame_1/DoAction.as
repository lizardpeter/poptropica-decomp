btnUse.onRelease = function()
{
   if(_root.island == "GameShow" && _root.camera.scene.useThumbDrive != undefined)
   {
      _root.camera.scene.useThumbDrive();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No reason to use the\nthumb drive here.");
   }
   _root.closePopup();
};
interactive = true;
