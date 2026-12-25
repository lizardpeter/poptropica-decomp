btnUse.onRelease = function()
{
   if(_root.desc == "BingoHall")
   {
      _root.camera.scene.useBingoTroll();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "What would I do\nwith it here?");
   }
   _root.closePopup();
};
interactive = true;
