btnUse.onRelease = function()
{
   if(_root.desc == "PeanutsYard")
   {
      _root.camera.scene.usePen();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I don't need to\nuse the pen here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
