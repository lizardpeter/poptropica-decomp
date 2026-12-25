if(_root.camera.scene.char.avatar.itemFrame == "sv_sprayer")
{
   btnPutOn._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnPutOn.onRelease = function()
{
   if(_root.desc == "BlackWidow" || _root.desc == "Picasso" || _root.desc == "Monet" || _root.desc == "VanGogh")
   {
      this._visible = false;
      btnTakeOff._visible = true;
      _root.camera.scene.useTurpentine();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"There\'s no reason to\nuse this here.");
   }
   _root.closePopup();
};
btnTakeOff.onRelease = function()
{
   if(_root.desc == "BlackWidow" || _root.desc == "Picasso" || _root.desc == "Monet" || _root.desc == "VanGogh")
   {
      if(!_root.camera.scene.char.avatar.checkEvent("villain_widowClean"))
      {
         _root.manualSay(_root.camera.scene.char,"I\'m still going\nto need this.");
      }
      else
      {
         _root.camera.scene.char.avatar.itemFrame = 1;
         _root.camera.scene.char.avatar.setParts();
         _root.camera.scene.char.avatar.savePartsToSO();
         this._visible = false;
         btnPutOn._visible = true;
      }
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
