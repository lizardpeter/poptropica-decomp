btnUse.onRelease = function()
{
   if(_root.island == "Train" && _root.camera.scene.useScissors != undefined)
   {
      _root.camera.scene.useScissors();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to\nuse the scissors here.");
   }
   _root.closePopup();
};
interactive = true;
