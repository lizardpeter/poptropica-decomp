if(_root.island == "LegendarySwords")
{
   btnPutOn._visible = false;
   btnTakeOff._visible = false;
}
else if(_root.camera.scene.char.avatar.itemFrame == "pSwish02")
{
   btnPutOn._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnPutOn.onRelease = function()
{
   _root.camera.scene.char.avatar.itemFrame = "pSwish02";
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   _root.camera.scene.char.action("pop");
   this._visible = false;
   btnTakeOff._visible = true;
   _root.closePopup();
};
btnTakeOff.onRelease = function()
{
   _root.camera.scene.char.avatar.itemFrame = 1;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   _root.camera.scene.char.action("pop");
   this._visible = false;
   btnPutOn._visible = true;
   _root.closePopup();
};
interactive = true;
