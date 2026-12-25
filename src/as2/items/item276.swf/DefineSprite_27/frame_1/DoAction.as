btnUse.onRelease = function()
{
   if(_root.camera.scene.callHorse != undefined)
   {
      if(_root.camera.scene.char.avatar.inHorse)
      {
         _root.manualSay(_root.camera.scene.char, "Elmer is right here.");
      }
      else
      {
         _root.camera.scene.callHorse();
      }
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "Elmer can't come here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
