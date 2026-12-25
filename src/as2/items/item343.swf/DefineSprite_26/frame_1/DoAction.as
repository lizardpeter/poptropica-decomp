btnUse.onRelease = function()
{
   if(_root.island == "Train" && _root.camera.scene.useTransformer != undefined)
   {
      _root.camera.scene.useTransformer();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "Why would I use it here?");
   }
   _root.closePopup();
};
interactive = true;
