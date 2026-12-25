btnUse.onRelease = function()
{
   if(_root.desc == "Leftside")
   {
      _root.camera.scene.useCarKeys();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to use\nthe car keys here.");
   }
   _root.closePopup();
};
interactive = true;
