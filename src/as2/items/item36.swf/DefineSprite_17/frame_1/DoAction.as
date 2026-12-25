if(_root.camera.scene.char.avatar.facialFrame == "viking3")
{
   btnPutOn._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnPutOn.onRelease = function()
{
   _root.camera.scene.char.avatar.facialFrame = "viking3";
   _root.camera.scene.char.avatar.overpantsFrame = "viking2";
   _root.camera.scene.char.avatar.packFrame = "viking2";
   _root.camera.scene.char.avatar.itemFrame = "vikingAxe";
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnTakeOff._visible = true;
};
btnTakeOff.onRelease = function()
{
   _root.camera.scene.char.avatar.facialFrame = 1;
   _root.camera.scene.char.avatar.overpantsFrame = 1;
   _root.camera.scene.char.avatar.packFrame = 1;
   _root.camera.scene.char.avatar.itemFrame = 1;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnPutOn._visible = true;
};
interactive = true;
