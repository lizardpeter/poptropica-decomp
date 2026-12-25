btnUse.onRelease = function()
{
   if(_root.desc == "DosCactos")
   {
      _root.camera.scene.useTulip();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's nothing to do\nwith the tulip here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
