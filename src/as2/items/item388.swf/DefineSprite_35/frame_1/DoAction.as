btnUse.onRelease = function()
{
   if(_root.island == "Ghost" && _root.camera.scene.char.avatar.checkEvent("ghost_shownRingToEngraver"))
   {
      _root.manualSay(_root.camera.scene.char, "The engraver gave me a date:\nAugust 18, 1929. Maybe I\nshould check the news archives.");
   }
   else if(_root.island == "Ghost" && _root.camera.scene.useRing != undefined)
   {
      _root.camera.scene.useRing();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "That's a fancy engraving!\nThe engraver might be able to\ntell me more about this ring.");
   }
   _root.closePopup();
};
interactive = true;
