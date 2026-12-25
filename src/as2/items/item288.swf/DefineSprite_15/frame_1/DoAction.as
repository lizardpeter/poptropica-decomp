btnUse.onRelease = function()
{
   if(_root.desc == "SurreyStreet" && !_root.camera.scene.char.avatar.checkItem(289))
   {
      _root.camera.scene.moveToAndFreeFregley();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No point in\nusing it here.");
   }
   _root.closePopup();
};
interactive = true;
