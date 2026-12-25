btnUse.onRelease = function()
{
   if(_root.camera.scene.bw)
   {
      _root.camera.scene.bw.useBigWheel();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I can\'t ride it here.");
   }
   _root.closePopup();
};
interactive = true;
