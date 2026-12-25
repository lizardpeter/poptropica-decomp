if(_root.camera.scene.char.avatar.itemFrame == "GhostTorch")
{
   btnUse._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnUse.onRelease = function()
{
   if(_root.island == "Ghost" && _root.camera.scene.sharedContent.useTorch != undefined)
   {
      _root.camera.scene.sharedContent.useTorch();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to\nuse the torch here.");
   }
   _root.closePopup();
};
btnTakeOff.onRelease = function()
{
   _root.camera.scene.char.avatar.itemFrame = 1;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   _root.closePopup();
};
interactive = true;
