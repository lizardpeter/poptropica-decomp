btnUse.onRelease = function()
{
   if(_root.desc == "ShroudExterior")
   {
      _root.camera.scene.useHook();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I don't need to\nuse this here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
