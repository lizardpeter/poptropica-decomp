btnUse.onRelease = function()
{
   if(_root.avatar.checkEvent("shipwreck_usedWrench"))
   {
      _root.manualSay(_root.char, "I already used the wrench\nto adjust the dial.");
      _root.closePopup();
   }
   else if(_root.island == "Shipwreck")
   {
      _root.popup("Shipwreck/whaleGadget.swf", true);
   }
   else
   {
      _root.manualSay(_root.char, "No reason to use it here.");
      _root.closePopup();
   }
};
interactive = true;
