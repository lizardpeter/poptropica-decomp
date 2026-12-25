btnUse.onRelease = function()
{
   if(_root.desc == "PeanutsPumpkins")
   {
      _root.camera.scene.useCandy();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I should save\nthis for later.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
