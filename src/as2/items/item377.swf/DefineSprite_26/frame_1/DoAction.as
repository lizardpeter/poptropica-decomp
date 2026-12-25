btnUse.onRelease = function()
{
   if(_root.island == "Ghost" && _root.camera.scene.usePickaxe != undefined)
   {
      _root.camera.scene.usePickaxe();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to\nuse the pickaxe here.");
   }
   _root.closePopup();
};
interactive = true;
