btnUse.onRelease = function()
{
   if(_root.desc == "RockRidge")
   {
      _root.camera.scene.useKey();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"This isn\'t the right\nplace to use this key.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
