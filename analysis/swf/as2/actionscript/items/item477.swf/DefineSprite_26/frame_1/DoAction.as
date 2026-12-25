btnUse.onRelease = function()
{
   if(_root.island == "Moon" && _root.camera.scene.useKeyCard != undefined)
   {
      _root.camera.scene.UseKeyCard();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I can\'t use it here.");
   }
   _root.closePopup();
};
interactive = true;
