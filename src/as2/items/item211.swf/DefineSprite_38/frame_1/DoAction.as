btnUse.onRelease = function()
{
   if(_root.desc == "SteamGarage")
   {
      _root.camera.scene.useCrank();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no point in using\nthe mech crank here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
