btnUse.onRelease = function()
{
   if(_root.island == "Vampire" && _root.camera.scene.useGlassEye != undefined)
   {
      _root.camera.scene.useGlassEye();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "Someone or something must\nbe missing this.");
   }
   _root.closePopup();
};
interactive = true;
