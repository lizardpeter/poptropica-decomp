btnUse.onRelease = function()
{
   if(_root.desc == "ConvenienceStore")
   {
      _root.camera.scene.useClassicalMusic();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's nothing to do\nwith the CD here.");
   }
   _root.closePopup();
};
interactive = true;
