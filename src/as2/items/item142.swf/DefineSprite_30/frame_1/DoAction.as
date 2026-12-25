btnUse.onRelease = function()
{
   if(_root.desc == "WebCafe" || _root.desc == "CounterDowntown")
   {
      _root.camera.scene.useTickets();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "These are for the\nunderground tunnel tour.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
