btnUse.onRelease = function()
{
   if(_root.island == "Vampire" && _root.camera.scene.useArmoryKey != undefined)
   {
      _root.camera.scene.useArmoryKey();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "This key unlocks the Armory.");
   }
   _root.closePopup();
};
interactive = true;
