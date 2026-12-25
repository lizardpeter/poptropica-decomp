btnUse.onRelease = function()
{
   if(_root.desc == "Treehouse")
   {
      _root.camera.scene.useGlasses();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's nothing to do\nwith the glasses here.");
   }
   _root.closePopup();
};
interactive = true;
