btnUse.onRelease = function()
{
   if(_root.desc == "TradeMain2")
   {
      _root.camera.scene.useChicken();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "What would I do with\na chicken here?");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
