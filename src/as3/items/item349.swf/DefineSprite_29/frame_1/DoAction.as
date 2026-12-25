char = _root.camera.scene.char;
if(_root.camera.scene.char.avatar.hairFrame == "mtMagiciansHatReward")
{
   btnUse._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnUse.onRelease = function()
{
   _root.camera.scene.char.avatar.hairFrame = "mtMagiciansHatReward";
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnTakeOff._visible = true;
};
btnTakeOff.onRelease = function()
{
   _root.camera.scene.char.avatar.hairFrame = 1;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnUse._visible = true;
};
interactive = true;
