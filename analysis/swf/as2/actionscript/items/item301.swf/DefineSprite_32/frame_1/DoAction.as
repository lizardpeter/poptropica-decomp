btnUse.onRelease = function()
{
   if(_root.desc == "Treehouse")
   {
      _root.camera.scene.useFrogCreekBook();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s nothing to do\nwith the book here.");
   }
   _root.closePopup();
};
interactive = true;
