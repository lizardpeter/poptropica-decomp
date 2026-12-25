btnUse.onRelease = function()
{
   if(_root.desc == "HubGuts")
   {
      _root.camera.scene.useVine();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no point in\nusing the vine here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
