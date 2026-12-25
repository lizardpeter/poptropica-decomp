btnUse.onRelease = function()
{
   if(_root.desc == "Restroom")
   {
      _root.camera.scene.useDoor();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"This isn\'t where\nthe door belongs.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
