btnUse.onRelease = function()
{
   if(_root.island == "Villain" && _root.camera.scene.atFinalDoor == true)
   {
      _root.camera.scene.char.loadScene("BinaryBard3", 120, 353);
      _root.closePopup();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I can't use this here.");
      _root.closePopup();
   }
};
interactive = true;
