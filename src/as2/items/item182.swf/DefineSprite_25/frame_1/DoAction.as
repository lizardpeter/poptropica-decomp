btnUse.onRelease = function()
{
   if(_root.desc == "TradeStore")
   {
      _root.camera.scene.useDoubloon();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I should save my\nmoney for something\nI really need.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
