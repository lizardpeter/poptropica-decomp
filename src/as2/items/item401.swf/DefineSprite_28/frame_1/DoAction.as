if(_root.avatar.checkEvent("shipwreck_usedWrench"))
{
   backVector.dial._rotation = 115;
}
btnUse.onRelease = function()
{
   if(_root.avatar.checkItem(1024))
   {
      _root.manualSay(_root.char, "I already called the whale.");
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
