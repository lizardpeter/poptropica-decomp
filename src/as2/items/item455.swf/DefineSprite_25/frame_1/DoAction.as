btnUse.onRelease = function()
{
   if(_root.camera.scene.sharedContent.loadSandals != undefined)
   {
      _root.camera.scene.sharedContent.loadSandals();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I can't use them here.");
   }
   _root.closePopup();
};
interactive = true;
