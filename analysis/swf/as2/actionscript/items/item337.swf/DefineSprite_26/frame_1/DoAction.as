btnUse.onRelease = function()
{
   if(_root.island == "Train" && _root.camera.scene.useLockPickBag != undefined)
   {
      _root.camera.scene.useLockPickBag();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s no reason to use the\nlock pick bag here.");
   }
   _root.closePopup();
};
interactive = true;
