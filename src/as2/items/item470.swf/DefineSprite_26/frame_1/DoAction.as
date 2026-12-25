btnUse.onRelease = function()
{
   if(_root.island == "Moon" && _root.camera.scene.useGingerAle == true)
   {
      _root.camera.scene.UseGingerAle();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I don't think I should use that here.");
   }
   _root.closePopup();
};
interactive = true;
