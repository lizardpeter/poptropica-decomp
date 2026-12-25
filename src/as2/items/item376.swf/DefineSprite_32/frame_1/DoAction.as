btnUse.onRelease = function()
{
   if(_root.island == "Ghost" && _root.camera.scene.useSardines != undefined)
   {
      _root.camera.scene.useSardines();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to\nuse the sardines here.");
   }
   _root.closePopup();
};
interactive = true;
