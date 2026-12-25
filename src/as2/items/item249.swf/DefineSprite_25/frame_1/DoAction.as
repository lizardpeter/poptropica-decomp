btnUse.onRelease = function()
{
   if(_root.desc == "MansionMuseum")
   {
      _root.camera.scene.useTooth();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I should bring this to\nthe lab for testing.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
