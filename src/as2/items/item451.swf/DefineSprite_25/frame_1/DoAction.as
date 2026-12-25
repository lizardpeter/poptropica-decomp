btnUse.onRelease = function()
{
   if(_root.camera.scene.useSuntanLotion != undefined)
   {
      _root.camera.scene.useSuntanLotion();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to use the\nsuntan lotion here.");
   }
   _root.closePopup();
};
interactive = true;
