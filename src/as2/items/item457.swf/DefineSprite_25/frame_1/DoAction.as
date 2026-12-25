btnUse.onRelease = function()
{
   if(_root.camera.scene.useFakeVomit != undefined)
   {
      _root.camera.scene.useFakeVomit();
   }
   else if(_root.camera.scene.sharedContent.useFakeVomit != undefined)
   {
      _root.camera.scene.sharedContent.useFakeVomit();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to use the\nfake vomit here.");
   }
   _root.closePopup();
};
interactive = true;
