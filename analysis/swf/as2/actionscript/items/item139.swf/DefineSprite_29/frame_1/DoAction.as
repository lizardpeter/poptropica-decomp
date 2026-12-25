btnUse.onRelease = function()
{
   if(_root.desc == "GuardRoom")
   {
      _root.camera.scene.useCard();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s nothing to\nuse it with here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
