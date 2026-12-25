btnUse.onRelease = function()
{
   if(_root.camera.scene.gScene.fnUseBlackHat != undefined)
   {
      if(!_root.camera.scene.gScene.fnUseBlackHat())
      {
         _root.manualSay(_root.char, "I need to find someone who\ncould play this role.");
      }
   }
   else if(_root.camera.scene.gScene.roomName == "Talent Agency")
   {
      _root.manualSay(_root.char, "I don't think anyone here would\nmake a good action actor.");
   }
   else
   {
      _root.manualSay(_root.char, "I need to find someone who\ncould play this role.");
   }
   _root.closePopup();
};
interactive = true;
