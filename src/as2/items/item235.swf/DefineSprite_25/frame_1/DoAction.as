btnUse.onRelease = function()
{
   if(_root.desc == "Turnpike")
   {
      _root.camera.scene.useCutters();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to\nuse these here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
