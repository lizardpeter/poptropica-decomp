btnUse.onRelease = function()
{
   if(_root.desc == "TradingPost")
   {
      _root.camera.scene.useTradeItem();
   }
   else if(_root.desc == "ClockTower")
   {
      _root.camera.scene.useOil();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "It's not much use here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
