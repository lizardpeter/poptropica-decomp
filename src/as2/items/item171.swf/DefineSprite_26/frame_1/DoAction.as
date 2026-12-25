btnUse.onRelease = function()
{
   if(_root.desc == "HadesTemple")
   {
      _root.camera.scene.usePomegranates();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No reason to\nuse them here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
