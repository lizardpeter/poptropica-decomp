if(_root.camera.scene.char.avatar.checkEvent("train_teslaFindDiff"))
{
   btnUse._visible = false;
}
btnUse.onRelease = function()
{
   if(_root.island == "Train" && _root.camera.scene.useCabinSketch != undefined)
   {
      _root.camera.scene.useCabinSketch();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char,"I need to go search\nTesla\'s Cabin.");
   }
   _root.closePopup();
};
