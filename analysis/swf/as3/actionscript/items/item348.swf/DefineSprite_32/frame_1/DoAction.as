char = _root.camera.scene.char;
if(_root.camera.scene.char.avatar.itemFrame == "mtEdisonBulbReward")
{
   btnUse._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnUse.onRelease = function()
{
   _root.camera.scene.char.avatar.itemFrame = "mtEdisonBulbReward";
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
   btnUse._visible = true;
};
interactive = true;
