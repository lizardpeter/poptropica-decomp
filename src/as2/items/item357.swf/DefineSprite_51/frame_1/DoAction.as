if(_root.avatar.checkEvent("gameshow_wonScaredy"))
{
   backVector.nextFrame();
}
btnUse.onRelease = function()
{
   if(_root.camera.scene.useScaredyTicket != undefined)
   {
      _root.camera.scene.useScaredyTicket();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "The Scaredy Pants game\nshow is in Istanbul.");
   }
   _root.closePopup();
};
interactive = true;
