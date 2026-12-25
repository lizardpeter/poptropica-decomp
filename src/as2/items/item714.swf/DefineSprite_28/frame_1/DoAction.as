btnUse.onRelease = function()
{
   if(_root.camera.scene.useLightBulb != undefined)
   {
      _root.camera.scene.useLightBulb();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to use\nthe light bulb here.");
   }
   _root.closePopup();
};
interactive = true;
