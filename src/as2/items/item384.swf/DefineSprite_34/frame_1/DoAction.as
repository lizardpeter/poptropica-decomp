btnUse.onRelease = function()
{
   if(_root.island == "Ghost" && _root.camera.scene.useKey != undefined)
   {
      _root.camera.scene.useKey();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason\nto use the Key here.");
   }
   _root.closePopup();
};
interactive = true;
