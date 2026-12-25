btnUse.onRelease = function()
{
   if(_root.desc == "SteamMain" || _root.desc == "Hibernation1" || _root.desc == "Hibernation2")
   {
      _root.camera.scene.useMultiTool();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I don\'t need to use\nthe multi-tool here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
