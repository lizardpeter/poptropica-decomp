char = _root.camera.scene.char;
if(_root.camera.scene.char.avatar.overshirtFrame == "TTamulet")
{
   btnUse._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnUse.onRelease = function()
{
   _root.camera.scene.char.avatar.overshirtFrame = "TTamulet";
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnTakeOff._visible = true;
   _root.camera.scene.sharedContent.showAmuletMenu();
   _root.closePopup();
};
btnTakeOff.onRelease = function()
{
   _root.camera.scene.char.avatar.overshirtFrame = 1;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnUse._visible = true;
   _root.closePopup();
};
interactive = true;
