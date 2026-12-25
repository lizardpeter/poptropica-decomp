if(_root.desc == "Bistro" || _root.island != "Spy")
{
   btnPutOn._visible = btnTakeOff._visible = false;
}
if(_root.camera.scene.char.avatar.facialFrame == "chameleon")
{
   btnPutOn._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnPutOn.onRelease = function()
{
   _root.camera.scene.char.avatar.facialFrame = "chameleon";
   _root.camera.scene.char.avatar.overpantsFrame = "chameleon";
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnTakeOff._visible = true;
};
btnTakeOff.onRelease = function()
{
   _root.camera.scene.char.avatar.facialFrame = 1;
   _root.camera.scene.char.avatar.overpantsFrame = 1;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnPutOn._visible = true;
};
interactive = true;
