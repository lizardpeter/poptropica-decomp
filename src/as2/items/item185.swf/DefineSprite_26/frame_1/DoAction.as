btnUse.onRelease = function()
{
   if(_root.desc == "CaribbeanPort")
   {
      _root.camera.scene.useCracker();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I should save this.\nIt might come in\nhandy later.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
