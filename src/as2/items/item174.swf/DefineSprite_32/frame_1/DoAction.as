if(_root.avatar.checkItem(1012))
{
   btnUse._visible = false;
}
else
{
   btnPutOn._visible = false;
   btnTakeOff._visible = false;
   backVector.textMessage._visible = false;
}
if(_root.camera.scene.char.avatar.itemFrame == "poseidon")
{
   btnPutOn._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnPutOn.onRelease = function()
{
   _root.camera.scene.char.avatar.itemFrame = "poseidon";
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnTakeOff._visible = true;
};
btnTakeOff.onRelease = function()
{
   _root.camera.scene.char.avatar.itemFrame = 1;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnPutOn._visible = true;
};
btnUse.onRelease = function()
{
   _root.manualSay(_root.camera.scene.char, "Poseidon said I'd\nknow what to do when\nthe time came.");
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
