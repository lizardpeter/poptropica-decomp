btnUse.onRelease = function()
{
   if(_root.desc == "Electronics")
   {
      _root.camera.scene.useNightWatchRobot();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to use this now.");
   }
   _root.closePopup();
};
interactive = true;
