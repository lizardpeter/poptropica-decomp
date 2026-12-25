btnUse.onRelease = function()
{
   if(_root.desc == "TradeMain" || _root.desc == "TradeMain2")
   {
      _root.camera.scene.useMirror();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s no point in\nusing the mirror here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
