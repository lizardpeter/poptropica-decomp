cookie = _root.avatar.FunBrain_so.data;
if(cookie.userData.mechData.toolFrame == 3)
{
   btnPutOn._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnPutOn.onRelease = function()
{
   if(cookie.userData.mechData.inMech)
   {
      _root.camera.scene.mech.avatar.changeTool(3);
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I need to be in the\nmech to attach this.");
   }
   _root.popupBack.btnClose.onRelease();
};
btnTakeOff.onRelease = function()
{
   if(cookie.userData.mechData.inMech)
   {
      _root.camera.scene.mech.avatar.changeTool(1);
   }
   else
   {
      _root.manualSay(_root.camera.scene.char, "I need to be in the\nmech to remove this.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
