btnUse.onRelease = function()
{
   if(_root.desc == "PeanutsMain")
   {
      _root.camera.scene.useBlanket();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "This isn't a good place\nto use the blanket.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
