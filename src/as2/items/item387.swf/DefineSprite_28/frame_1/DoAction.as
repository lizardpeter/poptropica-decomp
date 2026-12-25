btnExamine.onRelease = function()
{
   _root.popup("Ghost/letterToValiant.swf", true, true);
};
btnUse.onRelease = function()
{
   if(_root.island == "Ghost" && _root.camera.scene.useLocket != undefined)
   {
      _root.camera.scene.useLocket();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to\nuse the locket here.");
   }
   _root.closePopup();
};
interactive = true;
