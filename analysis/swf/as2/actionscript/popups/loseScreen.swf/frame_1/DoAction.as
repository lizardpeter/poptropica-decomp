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
      fldLose._y -= fldLose._height / 2;
   }
   if(scene.retryText)
   {
      fldRetry.text = scene.retryText;
   }
   if(scene.quitText)
   {
      fldQuit.text = scene.quitText;
   }
   var _loc1_;
   if(scene.doQuit == undefined)
   {
      fldQuit._visible = false;
      btnQuit._visible = false;
      _loc1_ = 320 - btnRetry._x;
      fldRetry._x += _loc1_;
      btnRetry._x += _loc1_;
   }
}
scene = _root.camera.scene;
fldLose.autoSize = "center";
init();
