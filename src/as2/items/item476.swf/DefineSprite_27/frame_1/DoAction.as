btnUse.onRelease = function()
{
   if(_root.island == "Moon")
   {
      if(!_root.avatar.checkEvent("moon_salernoEscaped"))
      {
         _root.closePopupFunction = function()
         {
            delete _root.closePopupFunction;
            _root.camera.scene.radioSquak("Salerno's hiding in the Bio-Dome! Step on it!");
         };
      }
      _root.popup("Moon/locatorDevice.swf", true);
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I can't use it here.");
      _root.closePopup();
   }
};
interactive = true;
