btnUse.onRelease = function()
{
   if(_root.camera.scene.useAntidote != undefined)
   {
      _root.camera.scene.useAntidote();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to use this now.");
   }
   _root.closePopup();
};
interactive = true;
