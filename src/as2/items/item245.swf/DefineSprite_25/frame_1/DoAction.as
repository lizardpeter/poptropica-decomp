btnUse.onRelease = function()
{
   if(_root.camera.scene.useWhistle != undefined)
   {
      _root.camera.scene.useWhistle();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "Now's not the\ntime for music.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
