function init()
{
   btnRetry.onRelease = function()
   {
      scene.doRetry();
   };
   btnQuit.onRelease = function()
   {
      scene.doQuit();
   };
   if(scene.loseText)
   {
      fldLose.text = scene.loseText;
   }
   if(scene.retryText)
   {
      fldRetry.text = scene.retryText;
   }
   if(scene.quitText)
   {
      fldQuit.text = scene.quitText;
   }
   if(scene.doQuit == undefined)
   {
      fldQuit._visible = false;
      btnQuit._visible = false;
      fldLose._y += 30;
      fldRetry._y += 30;
      btnRetry._y += 30;
   }
}
stop();
bg.onRollOver = _root.useArrow;
scene = _root.camera.scene;
init();
_alpha = 0;
onEnterFrame = function()
{
   if(_alpha < 100)
   {
      _alpha = _alpha + 10;
   }
   else
   {
      delete onEnterFrame;
   }
};
if(_root.desc == "FudgeRoom")
{
   gotoAndStop(2);
}
else if(_root.desc == "TrashRoom")
{
   gotoAndStop(3);
}
