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
if(_root.camera.scene.char.avatar.hairFrame == "hades")
{
   btnPutOn._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnPutOn.onRelease = function()
{
   _root.camera.scene.char.avatar.hairFrame = "hades";
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnTakeOff._visible = true;
};
btnTakeOff.onRelease = function()
{
   _root.camera.scene.char.avatar.hairFrame = "hades2";
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnPutOn._visible = true;
};
btnUse.onRelease = function()
{
   _root.manualSay(_root.camera.scene.char, "Hades said I'd\nknow what to do when\nthe time came.");
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
