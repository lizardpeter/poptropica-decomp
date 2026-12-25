btnUse.onRelease = function()
{
   if(_root.desc == "GardenHut")
   {
      _root.camera.scene.useBonsaiScissors();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s nothing to do\nwith the scissors here.");
   }
   _root.closePopup();
};
interactive = true;
