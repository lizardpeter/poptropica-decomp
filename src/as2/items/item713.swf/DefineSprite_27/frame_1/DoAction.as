btnUse.onRelease = function()
{
   if(_root.camera.scene.useBoltCutters != undefined)
   {
      _root.camera.scene.useBoltCutters();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No reason to use the\nbolt cutters here.");
   }
   _root.closePopup();
};
interactive = true;
