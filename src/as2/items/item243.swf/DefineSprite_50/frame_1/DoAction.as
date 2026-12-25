btnUse.onRelease = function()
{
   if(_root.camera.scene.usePhoto != undefined)
   {
      _root.camera.scene.usePhoto();
   }
   else if(backVector.photos._currentframe == 2)
   {
      _root.manualSay(_root.camera.scene.char, "The guys at the pub\nwill want to see this!");
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "There's no reason to show\nthe photo to anyone here.");
   }
   _root.popupBack.btnClose.onRelease();
};
if(_root.avatar.checkEvent("cryptid_haveLochPhoto3"))
{
   backVector.photos.gotoAndStop(3);
}
else if(_root.avatar.checkEvent("cryptid_haveLochPhoto2"))
{
   backVector.photos.gotoAndStop(2);
}
interactive = true;
