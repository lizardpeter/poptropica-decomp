if(_root.avatar.checkEvent("gameshow_wonSpin"))
{
   backVector.nextFrame();
}
btnUse.onRelease = function()
{
   if(_root.camera.scene.useSpinTicket != undefined)
   {
      _root.camera.scene.useSpinTicket();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "The Spin for Riches\ngame show is in Miami.");
   }
   _root.closePopup();
};
interactive = true;
