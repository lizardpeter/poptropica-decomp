if(_root.avatar.checkEvent("gameshow_passedYoshi"))
{
   backVector.nextFrame();
}
btnUse.onRelease = function()
{
   if(_root.camera.scene.useYoshiTicket != undefined)
   {
      _root.camera.scene.useYoshiTicket();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "This game show\nis in Tokyo.");
   }
   _root.closePopup();
};
interactive = true;
