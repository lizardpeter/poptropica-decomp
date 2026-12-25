if(_root.avatar.checkEvent("gameshow_wonBrainiacs"))
{
   backVector.nextFrame();
}
btnUse.onRelease = function()
{
   if(_root.camera.scene.useBrainiacsTicket != undefined)
   {
      _root.camera.scene.useBrainiacsTicket();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "The Brainiacs game\nshow is in Moscow.");
   }
   _root.closePopup();
};
interactive = true;
