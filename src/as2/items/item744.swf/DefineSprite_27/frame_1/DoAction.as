btnUse.onRelease = function()
{
   if(_root.camera.scene.gScene.fnUseHeadshot != undefined)
   {
      _root.camera.scene.gScene.fnUseHeadshot();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I need to find an actress\nthat can play this role.");
   }
   _root.closePopup();
};
interactive = true;
