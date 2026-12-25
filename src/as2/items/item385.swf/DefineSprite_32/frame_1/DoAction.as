btnUse.onRelease = function()
{
   if(_root.island == "Ghost" && _root.camera.scene.useSalt != undefined)
   {
      _root.camera.scene.useSalt();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "Now is not the\ntime for salt.");
   }
   _root.closePopup();
};
interactive = true;
