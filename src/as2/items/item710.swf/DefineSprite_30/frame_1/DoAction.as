btnUse.onRelease = function()
{
   if(_root.camera.scene.useCarKeys != undefined)
   {
      _root.camera.scene.useCarKeys();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "It looks like these\nare the keys to\na Dorf Bean car.");
   }
   _root.closePopup();
};
interactive = true;
