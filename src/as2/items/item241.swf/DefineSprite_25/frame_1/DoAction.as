btnUse.onRelease = function()
{
   if(_root.desc == "MansionMuseum")
   {
      _root.camera.scene.useShells();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I should bring these back\nto the lab for testing.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
