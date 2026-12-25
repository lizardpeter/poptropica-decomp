btnUse.onRelease = function()
{
   if(_root.desc == "Wharf")
   {
      _root.camera.scene.useKeycard();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to use this\nright now.");
   }
   _root.closePopup();
};
interactive = true;
