btnUse.onRelease = function()
{
   if(_root.desc == "Beach")
   {
      _root.camera.scene.useSunblock();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to use the\nsunblock here.");
   }
   _root.closePopup();
};
interactive = true;
