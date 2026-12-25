btnUse.onRelease = function()
{
   if(_root.island == "Ghost" && _root.camera.scene.useBinoculars != undefined)
   {
      _root.camera.scene.useBinoculars();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I don't need to use\nthe binoculars here.");
   }
   _root.closePopup();
};
interactive = true;
