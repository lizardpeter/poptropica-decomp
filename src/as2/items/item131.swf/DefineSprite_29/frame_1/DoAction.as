btnUse.onRelease = function()
{
   if(_root.desc == "CounterDowntown")
   {
      _root.camera.scene.useTicket();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "This is for the\nunderground tunnel tour.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
