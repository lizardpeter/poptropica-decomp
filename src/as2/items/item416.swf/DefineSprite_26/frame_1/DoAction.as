btnUse.onRelease = function()
{
   if(_root.island == "Vampire" && _root.camera.scene.useGarlic != undefined)
   {
      _root.camera.scene.useGarlic();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I might need this later.");
   }
   _root.closePopup();
};
interactive = true;
