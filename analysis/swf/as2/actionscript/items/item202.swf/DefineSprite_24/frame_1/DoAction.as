btnUse.onRelease = function()
{
   if(_root.desc == "SteamAlly" || _root.desc == "SteamHub")
   {
      _root.camera.scene.useBattery();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I don\'t need to use\nthe steam battery here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
