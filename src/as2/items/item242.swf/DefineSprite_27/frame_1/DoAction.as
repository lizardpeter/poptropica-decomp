btnUse.onRelease = function()
{
   if(_root.camera.scene.useCamera != undefined)
   {
      _root.camera.scene.useCamera();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no need to\ntake a photo here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
