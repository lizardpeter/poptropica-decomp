btnUse.onRelease = function()
{
   if(_root.desc == "Arcade")
   {
      _root.camera.scene.useFrisbee();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to use the\nflying disc here.");
   }
   _root.closePopup();
};
interactive = true;
