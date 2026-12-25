btnUse.onRelease = function()
{
   if(_root.desc == "GrammasStreet")
   {
      _root.camera.scene.useShovel();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's nothing to do\nwith the shovel here.");
   }
   _root.closePopup();
};
interactive = true;
