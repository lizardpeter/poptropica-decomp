if(_root.camera.scene.char.avatar.itemFrame == "sv_drill")
{
   btnPutOn._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnPutOn.onRelease = function()
{
   if(_root.desc == "DrHareTop" || _root.desc == "DrHareBottom" || _root.desc == "DrHareMiddle")
   {
      this._visible = false;
      btnTakeOff._visible = true;
      _root.camera.scene.useDrill();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to\nuse this here.");
   }
   _root.closePopup();
};
btnTakeOff.onRelease = function()
{
   if(_root.desc == "DrHareTop" || _root.desc == "DrHareBottom" || _root.desc == "DrHareMiddle")
   {
      this._visible = false;
      btnTakeOff._visible = true;
      _root.camera.scene.useDrill();
   }
   else
   {
      _root.camera.scene.char.avatar.itemFrame = 1;
      _root.camera.scene.char.avatar.setParts();
      _root.camera.scene.char.avatar.savePartsToSO();
      this._visible = false;
      btnPutOn._visible = true;
   }
   _root.closePopup();
};
interactive = true;
