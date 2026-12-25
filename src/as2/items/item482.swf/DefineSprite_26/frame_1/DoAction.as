btnUse.onRelease = function()
{
   if(_root.island == "Villain")
   {
      _root.manualSay(_root.camera.scene.char, "I need to find something\nto fill this up with.");
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason\nto use this here.");
   }
   _root.closePopup();
};
interactive = true;
