if(_root.camera.scene.char.avatar.facialFrame == "Skull_Mask")
{
   btnPutOn._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnPutOn.onRelease = function()
{
   _root.camera.scene.char.avatar.facialFrame = "Skull_Mask";
   _root.camera.scene.char.avatar.savePartsToSO();
   _root.camera.scene.char.avatar.loadPart("facial", "Skull_Mask");
   this._visible = false;
   btnTakeOff._visible = true;
   _root.closePopup();
};
btnTakeOff.onRelease = function()
{
   _root.camera.scene.char.avatar.facialFrame = 1;
   _root.camera.scene.char.avatar.loadPart("facial", 1);
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnPutOn._visible = true;
   _root.closePopup();
};
interactive = true;
