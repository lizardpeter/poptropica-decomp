btnUse.onRelease = function()
{
   if(_root.island == "Train" && _root.camera.scene.useLuggageKey != undefined)
   {
      _root.camera.scene.useLuggageKey();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to use\nthe luggage key here.");
   }
   _root.closePopup();
};
interactive = true;
