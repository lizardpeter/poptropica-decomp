btnUse.onRelease = function()
{
   if(_root.desc == "SteamGarage")
   {
      _root.camera.scene.useMotor();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "The steam motor\nwon't help me here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
