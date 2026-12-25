char = _root.char;
if(char.avatar.checkEvent("boardwalk_crabGotBill"))
{
   backVector.hook.gotoAndStop(1);
}
else if(char.avatar.checkEvent("boardwalk_caughtCrab"))
{
   backVector.hook.gotoAndStop(3);
}
else if(char.avatar.checkEvent("boardwalk_usedFishSticks"))
{
   backVector.hook.gotoAndStop(2);
}
btnUse.onRelease = function()
{
   if(_root.camera.scene.sharedContent.addHelicopter != undefined)
   {
      _root.camera.scene.sharedContent.addHelicopter();
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I can't use it here.");
   }
   _root.closePopup();
};
interactive = true;
