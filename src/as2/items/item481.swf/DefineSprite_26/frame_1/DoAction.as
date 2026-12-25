btnUse.onRelease = function()
{
   if(_root.island == "Villain")
   {
      if(_root.camera.scene.char.avatar.checkItem(482))
      {
         _root.manualSay(_root.camera.scene.char, "I can use this\nin the sprayer!");
         _root.camera.scene.char.avatar.deleteItem(482);
         _root.camera.scene.char.avatar.getItem(483);
      }
      else if(_root.camera.scene.char.avatar.checkItem(483))
      {
         _root.manualSay(_root.camera.scene.char, "I've already put\nthe Turpentine in\nthe sprayer.");
      }
      else
      {
         _root.manualSay(_root.camera.scene.char, "Turpentine makes great paint\nthinner, but I'd need some\nway to apply it.");
      }
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "No need to use the\nTurpentine here.");
   }
   _root.closePopup();
};
interactive = true;
