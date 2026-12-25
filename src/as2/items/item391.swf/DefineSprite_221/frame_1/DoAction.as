btnExamine.onRelease = function()
{
   _root.popup("Ghost/photoExamine.swf", true, true);
};
btnUse.onRelease = function()
{
   if(_root.island == "Ghost" && _root.camera.scene.usePhoto != undefined)
   {
      _root.camera.scene.usePhoto();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to\nuse the photo here.");
   }
   _root.closePopup();
};
interactive = true;
