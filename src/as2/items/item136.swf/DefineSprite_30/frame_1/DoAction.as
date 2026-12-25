btnUse.onRelease = function()
{
   if(_root.desc == "CottageExterior")
   {
      _root.camera.scene.useKey();
   }
   else if(_root.desc == "CottageInterior")
   {
      _root.manualSay(_root.camera.scene.char, "The key goes\nto the door.");
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's nothing to\nuse it with here.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
