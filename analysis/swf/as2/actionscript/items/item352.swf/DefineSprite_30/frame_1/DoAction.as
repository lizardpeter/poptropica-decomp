char = _root.camera.scene.char;
if(_root.camera.scene.fanClick)
{
   btnEquip._visible = false;
}
else
{
   btnTurnOff._visible = false;
}
btnEquip.onRelease = function()
{
   _root.camera.scene.sharedContent.equipFan();
   _root.closePopup();
};
btnTurnOff.onRelease = function()
{
   _root.camera.scene.sharedContent.removeFan();
   delete this.onRelease;
   _root.pointer.gotoAndStop("loading");
};
interactive = true;
