btnUse.onRelease = function()
{
   if(_root.desc == "SchoolExterior")
   {
      _root.camera.scene.useWiperFluid();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to user the\nwiper fluid here.");
   }
   _root.closePopup();
};
interactive = true;
