btnUse.onRelease = function()
{
   if(_root.desc == "GreatBridge")
   {
      _root.camera.scene.useBait();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s no point in using\nthe rotten fish here.");
   }
   _root.closePopup();
};
interactive = true;
