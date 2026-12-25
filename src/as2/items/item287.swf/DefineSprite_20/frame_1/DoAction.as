btnUse.onRelease = function()
{
   if(_root.desc == "GregsHouse")
   {
      _root.camera.scene.unlockLaundryRoom();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I can't use this here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
