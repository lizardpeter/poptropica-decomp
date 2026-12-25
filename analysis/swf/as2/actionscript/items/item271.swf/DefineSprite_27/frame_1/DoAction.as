btnUse.onRelease = function()
{
   if(_root.desc == "RockRidge")
   {
      _root.camera.scene.useNugget();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s probably a better\nplace to spend this.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
