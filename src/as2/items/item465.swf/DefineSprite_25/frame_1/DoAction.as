btnUse.onRelease = function()
{
   if(_root.desc == "Leftside")
   {
      _root.camera.scene.useJumboPrize();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to use the\njumbo prize here.");
   }
   _root.closePopup();
};
interactive = true;
