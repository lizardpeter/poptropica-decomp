btnUse.onRelease = function()
{
   if(_root.desc == "TreasurePort")
   {
      _root.camera.scene.useShovel();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No point in\ndigging here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
