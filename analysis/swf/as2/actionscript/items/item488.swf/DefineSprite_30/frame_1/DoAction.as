btnTakeOff._visible = false;
if(_root.camera.scene.enableStopWatch == true)
{
   btnPutOn._visible = true;
   backVector.textMessage._visible = true;
}
else
{
   btnPutOn._visible = false;
   backVector.textMessage._visible = false;
}
if(_root.camera.scene.char.avatar.itemFrame == "sv_watch")
{
   btnPutOn._visible = false;
   btnTakeOff._visible = true;
}
btnPutOn.onRelease = function()
{
   _root.camera.scene.char.avatar.itemFrame = "sv_watch";
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   _root.camera.scene.readyStopWatch();
   _root.closePopup();
};
btnTakeOff.onRelease = function()
{
   _root.camera.scene.char.avatar.itemFrame = 1;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   _root.camera.scene.stowStopWatch();
   _root.closePopup();
};
interactive = true;
