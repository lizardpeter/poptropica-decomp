btnUse.onRelease = function()
{
   if(_root.camera.scene.useMedicalGun != undefined)
   {
      _root.camera.scene.useMedicalGun();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I should use this\n on Dr. Romero.");
   }
   _root.closePopup();
};
interactive = true;
