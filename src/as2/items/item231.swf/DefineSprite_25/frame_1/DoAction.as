btnUse.onRelease = function()
{
   if(_root.desc == "GeneralStore")
   {
      _root.camera.scene.useMoney();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I don't want to spend\nthe money here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
