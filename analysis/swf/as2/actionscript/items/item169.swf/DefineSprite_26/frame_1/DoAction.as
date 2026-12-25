btnUse.onRelease = function()
{
   if(_root.desc == "MountOlympus1")
   {
      _root.camera.scene.useDrachma();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s nothing to buy\nwith one drachma here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
