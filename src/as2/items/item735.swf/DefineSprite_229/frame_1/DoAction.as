if(_root.camera.scene.char.avatar.overshirtFrame == "nw_badge")
{
   btnEquip._visible = false;
}
else
{
   btnRemove._visible = false;
}
btnEquip.onRelease = function()
{
   this._visible = false;
   btnRemove._visible = true;
   _root.camera.scene.char.avatar.overshirtFrame = "nw_badge";
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   _root.closePopup();
};
btnRemove.onRelease = function()
{
   _root.camera.scene.char.avatar.overshirtFrame = 1;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnEquip._visible = true;
   _root.closePopup();
};
interactive = true;
