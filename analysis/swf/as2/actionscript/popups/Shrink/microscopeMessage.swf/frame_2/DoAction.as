if(_root.desc == "BedroomShrunk01")
{
   artMask._visible = false;
   border._visible = false;
}
else
{
   art.setMask(artMask);
   _root.popupClose.btnClose.onRelease = function()
   {
      _root.camera.scene.closeMicroMessage();
   };
}
