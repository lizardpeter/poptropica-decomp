btnUse.onRelease = function()
{
   if(_root.desc == "LochCastle")
   {
      _root.camera.scene.useRowboat();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s no rowboat here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
