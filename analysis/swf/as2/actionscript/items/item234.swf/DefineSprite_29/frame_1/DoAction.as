btnUse.onRelease = function()
{
   if(_root.desc == "KiteStore")
   {
      _root.camera.scene.useRope();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I don\'t need to\nuse the rope here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
