_root.useArrow();
btnRetry.onRelease = function()
{
   _root.camera.scene.char.loadScene("GameShowMain",724,-200);
};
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
