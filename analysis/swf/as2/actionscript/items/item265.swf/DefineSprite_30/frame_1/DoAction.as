btnUse.onRelease = function()
{
   if(_root.desc == "MarshalsOffice")
   {
      _root.camera.scene.usePortrait();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s not point in using\nmy portrait here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
