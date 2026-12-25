if(_root.camera.scene.char.avatar.checkSpecialAbility("sparklePower"))
{
   btnUse._visible = false;
}
else
{
   btnTurnOff._visible = false;
}
btnUse.onRelease = function()
{
   _root.camera.scene.char.avatar.addSpecialAbility("sparklePower", 0);
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   _root.closePopup();
};
btnTurnOff.onRelease = function()
{
   _root.camera.scene.char.avatar.itemFrame = 1;
   _root.camera.scene.char.avatar.removeSpecialAbility("sparklePower");
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   _root.closePopup();
};
interactive = true;
