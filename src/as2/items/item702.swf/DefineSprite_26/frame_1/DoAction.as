btnUse.onRelease = function()
{
   if(_root.camera.scene.useWonkaCane != undefined)
   {
      _root.camera.scene.useWonkaCane();
   }
   else
   {
      _root.manualSay(_root.char, "There's no reason to\nuse the cane here.");
   }
   _root.closePopup();
};
interactive = true;
