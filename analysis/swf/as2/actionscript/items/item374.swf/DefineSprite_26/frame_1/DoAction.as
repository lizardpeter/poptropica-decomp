btnUse.onRelease = function()
{
   if(_root.island == "Ghost" && _root.camera.scene.useCamera == true)
   {
      _root.trc("call camera");
      _root.camera.scene.UseCamera();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"Now\'s not the best time to\ntake a photo, and I don\'t\nwant to waste the film.");
   }
   _root.closePopup();
};
interactive = true;
