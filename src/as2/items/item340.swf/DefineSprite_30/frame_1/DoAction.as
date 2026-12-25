function usePencil()
{
   _root.FunBrain_so.data.usingTrainPencil = true;
   _root.popup("Train/porterNotePad.swf", true, true);
}
btnUse.onRelease = function()
{
   if(_root.avatar.checkItem(342) && !_root.avatar.checkEvent("train_investigatedJuice"))
   {
      usePencil();
   }
   else if(_root.island == "Train" && _root.camera.scene.usePencil != undefined)
   {
      _root.camera.scene.usePencil();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no point in using\nthe pencil right now.");
   }
   _root.closePopup();
};
interactive = true;
