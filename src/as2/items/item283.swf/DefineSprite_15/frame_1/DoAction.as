btnUse.onRelease = function()
{
   if(_root.desc == "SurreyStreet")
   {
      _root.camera.scene.useCarrot();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "This isn't a good place\nto use the carrot.");
   }
   _root.closePopup();
};
interactive = true;
