btnUse.onRelease = function()
{
   if(_root.camera.scene.sharedContent.useFishSticks != undefined)
   {
      _root.camera.scene.sharedContent.useFishSticks();
   }
   else
   {
      _root.manualSay(_root.char, "There's no point\nin using it here.");
   }
   _root.closePopup();
};
interactive = true;
