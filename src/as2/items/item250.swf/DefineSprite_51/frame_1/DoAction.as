btnUse.onRelease = function()
{
   if(_root.camera.scene.useTrack != undefined)
   {
      _root.camera.scene.useTrack();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to show\nthe photo to anyone here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
