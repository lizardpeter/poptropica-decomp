btnUse.onRelease = function()
{
   if(_root.desc == "PeanutsYard")
   {
      _root.camera.scene.useFootball();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "Now is not the time\nto play football.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
