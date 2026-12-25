btnUse.onRelease = function()
{
   if(_root.desc == "Governor")
   {
      _root.camera.scene.useCandle();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There might be a better\nplace to use this.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
