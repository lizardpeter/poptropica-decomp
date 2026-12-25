btnUse.onRelease = function()
{
   if(_root.desc == "LochCastle")
   {
      _root.camera.scene.useSubmarine();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I can't use it here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
