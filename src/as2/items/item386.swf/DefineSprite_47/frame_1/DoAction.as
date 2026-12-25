btnUse.onRelease = function()
{
   if(_root.island == "Ghost" && _root.camera.scene.useMoney != undefined)
   {
      _root.camera.scene.useMoney();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "This is a lot of money.\nPerhaps I should put\nit in a safe place.");
   }
   _root.closePopup();
};
interactive = true;
