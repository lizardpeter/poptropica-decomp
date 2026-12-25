btnUse.onRelease = function()
{
   if(_root.island == "Vampire" && _root.camera.scene.useSyringe != undefined)
   {
      _root.camera.scene.useSyringe();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I should save this\nuntil I need it.");
   }
   _root.closePopup();
};
interactive = true;
