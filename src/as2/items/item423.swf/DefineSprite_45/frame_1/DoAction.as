btnUse.onRelease = function()
{
   if(_root.island == "Vampire" && _root.camera.scene.useCageKey != undefined)
   {
      _root.camera.scene.useCageKey();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "This must be the\nkey to the cage.");
   }
   _root.closePopup();
};
interactive = true;
