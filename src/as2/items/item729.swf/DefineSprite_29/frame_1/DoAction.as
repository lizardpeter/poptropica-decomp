if(_root.camera.scene.char.avatar.itemFrame == "nw_blowtorch")
{
   btnEquip._visible = false;
}
else
{
   btnRemove._visible = false;
}
btnEquip.onRelease = function()
{
   if(_root.desc == "Vent")
   {
      this._visible = false;
      btnRemove._visible = true;
      _root.camera.scene.char.avatar.itemFrame = "nw_blowtorch";
      _root.camera.scene.char.avatar.setParts();
      _root.camera.scene.char.avatar.savePartsToSO();
   }
   else if(_root.camera.scene.useBlowtorch != undefined)
   {
      _root.camera.scene.useBlowtorch();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to\nuse this here.");
   }
   _root.closePopup();
};
btnRemove.onRelease = function()
{
   if(_root.desc == "Vent")
   {
      _root.manualSay(_root.camera.scene.char, "I'm going to need this\nto get around in here.");
   }
   else
   {
      _root.camera.scene.char.avatar.itemFrame = 1;
      _root.camera.scene.char.avatar.setParts();
      _root.camera.scene.char.avatar.savePartsToSO();
      this._visible = false;
      btnEquip._visible = true;
   }
   _root.closePopup();
};
interactive = true;
