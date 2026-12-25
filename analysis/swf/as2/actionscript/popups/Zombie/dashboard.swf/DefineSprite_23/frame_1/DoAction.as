stop();
_root.closePopupFunction = function()
{
   delete _root.closePopupFunction;
   _root.camera.scene.turnLightsOff();
};
