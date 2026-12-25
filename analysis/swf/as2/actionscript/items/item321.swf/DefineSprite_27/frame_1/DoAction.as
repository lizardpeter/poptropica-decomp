btnUse.onRelease = function()
{
   if(_root.camera.scene.useThumbDrive != undefined)
   {
      _root.camera.scene.useThumbDrive();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"This isn\'t a good place\nto use the thumb drive.");
   }
   _root.closePopup();
};
interactive = true;
