if(_root.avatar.checkEvent("ghost_placedThermometer"))
{
   backVector.thermometerBottom._visible = false;
}
btnUse.onRelease = function()
{
   if(!backVector.thermometerBottom._visible)
   {
      _root.manualSay(_root.camera.scene.char, "The remote sensor should\nautomatically let me know if\nthe temperature changes.");
   }
   else if(_root.island == "Ghost" && _root.camera.scene.useThermometer != undefined)
   {
      _root.camera.scene.useThermometer();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I don't think this\nis the best place to\nuse the thermometer.");
   }
   _root.closePopup();
};
interactive = true;
