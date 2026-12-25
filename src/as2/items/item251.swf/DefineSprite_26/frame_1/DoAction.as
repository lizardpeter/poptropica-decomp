btnUse.onRelease = function()
{
   if(_root.desc == "CliffPark")
   {
      _root.camera.scene.useKite();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "This isn't a good place\nfor kite surfing.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
