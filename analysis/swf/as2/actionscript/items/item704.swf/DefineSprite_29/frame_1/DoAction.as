if(_root.camera.scene.char.avatar.itemFrame == "wkcream")
{
   btnEquip._visible = false;
}
else
{
   btnTurnOff._visible = false;
}
btnEquip.onRelease = function()
{
   _root.camera.scene.char.avatar.itemFrame = "wkcream";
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
   btnEquip._visible = true;
};
interactive = true;
