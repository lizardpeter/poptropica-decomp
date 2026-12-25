btnUse.onRelease = function()
{
   if(_root.desc == "Beach")
   {
      _root.camera.scene.useKeychain();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to use the\nkeychain here.");
   }
   _root.closePopup();
};
interactive = true;
