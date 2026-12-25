btnUse.onRelease = function()
{
   if(_root.desc == "SteamHub")
   {
      _root.camera.scene.useCrab();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "What would I do with\nthe crab here?");
   }
   _root.popupBack.btnClose.onRelease();
};
if(_root.avatar.checkEvent("steam_openedHatch"))
{
   backVector.crab.nextFrame();
   btnUse.onRelease = function()
   {
      _root.manualSay(_root.camera.scene.char, "This little fella has\nalready served his purpose.");
      _root.popupBack.btnClose.onRelease();
   };
}
interactive = true;
