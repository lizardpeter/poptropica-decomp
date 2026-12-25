if(_root.avatar.checkEvent("gameshow_wonKerplunk"))
{
   backVector.nextFrame();
}
btnUse.onRelease = function()
{
   if(_root.camera.scene.useKerplunkTicket != undefined)
   {
      _root.camera.scene.useKerplunkTicket();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "The Kerplunk game show\nis in Buenos Aires.");
   }
   _root.closePopup();
};
interactive = true;
