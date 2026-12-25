if(_root.camera.scene.char.avatar.itemFrame == "pSodaBottle")
{
   btnUse._visible = false;
}
else
{
   btnTurnOff._visible = false;
}
btnUse.onRelease = function()
{
   _root.camera.scene.char.avatar.itemFrame = "pSodaBottle";
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnTurnOff._visible = true;
};
btnTurnOff.onRelease = function()
{
   _root.camera.scene.char.avatar.itemFrame = 1;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnUse._visible = true;
};
interactive = true;
