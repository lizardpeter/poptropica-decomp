btnUse.onRelease = function()
{
   if(_root.camera.scene.useShears != undefined)
   {
      _root.camera.scene.useShears();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "Why would I\nuse them here?");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
