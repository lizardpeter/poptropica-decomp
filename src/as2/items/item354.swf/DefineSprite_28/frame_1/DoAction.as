btnUse.onRelease = function()
{
   if(_root.island == "GameShow")
   {
      _root.camera.scene.sharedContent.callJet();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I can't use it here.");
   }
   _root.closePopup();
};
interactive = true;
