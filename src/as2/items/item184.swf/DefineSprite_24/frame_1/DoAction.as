btnUse.onRelease = function()
{
   if(_root.desc == "ChinaPort")
   {
      _root.camera.scene.useMallet();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No reason to\nuse it here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
