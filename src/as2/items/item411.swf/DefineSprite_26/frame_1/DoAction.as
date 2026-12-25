btnUse.onRelease = function()
{
   if(_root.island == "Vampire" && _root.camera.scene.useCrowbar != undefined)
   {
      _root.camera.scene.useCrowbar();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I don't need to use\nthe crowbar here.");
   }
   _root.closePopup();
};
interactive = true;
