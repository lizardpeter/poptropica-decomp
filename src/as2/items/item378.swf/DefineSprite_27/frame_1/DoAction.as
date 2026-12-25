btnUse.onRelease = function()
{
   if(_root.island == "Ghost" && _root.camera.scene.useBuns != undefined)
   {
      _root.camera.scene.useBuns();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "These might come\nin handy later.");
   }
   _root.closePopup();
};
interactive = true;
