btnUse.onRelease = function()
{
   if(_root.desc == "VillainMain" || _root.desc == "PrisonExterior" || _root.desc == "Ocean")
   {
      _root.camera.scene.useWalkieTalkie();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to use the\nWalkie Talkie here.");
   }
   _root.closePopup();
};
interactive = true;
