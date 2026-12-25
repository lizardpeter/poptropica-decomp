btnUse.onRelease = function()
{
   if(_root.camera.scene.segway.useCharger != undefined)
   {
      _root.camera.scene.segway.useCharger();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's nothing here\nthat I need to charge.");
   }
   _root.closePopup();
};
interactive = true;
