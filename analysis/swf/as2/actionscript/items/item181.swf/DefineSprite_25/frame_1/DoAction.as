btnUse.onRelease = function()
{
   if(_root.desc == "TradeMain")
   {
      _root.camera.scene.useFeed();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s no reason\nto use it here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
