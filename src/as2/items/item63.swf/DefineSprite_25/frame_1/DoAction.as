if(_root.desc == "Bistro" || _root.island != "Spy" || _root.globalScene)
{
   btnPutOn._visible = btnTakeOff._visible = false;
}
if(_root.camera.scene.char.avatar.overshirtFrame == "grappleTie")
{
   btnPutOn._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnPutOn.onRelease = function()
{
   _root.camera.scene.char.avatar.overshirtFrame = "grappleTie";
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnTakeOff._visible = true;
};
btnTakeOff.onRelease = function()
{
   _root.camera.scene.char.avatar.overshirtFrame = 1;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnPutOn._visible = true;
};
interactive = true;
