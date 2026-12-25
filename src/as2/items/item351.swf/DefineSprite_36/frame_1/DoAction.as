btnUse.onRelease = function()
{
   if(_root.island == "GameShow" && _root.camera.scene.useToolkit != undefined)
   {
      _root.camera.scene.useToolkit();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I don't need to use\nthe toolkit here.");
   }
   _root.closePopup();
};
interactive = true;
