function init()
{
   btnRetry.onRelease = function()
   {
      _root.camera.scene.doRetry();
   };
   btnQuit.onRelease = function()
   {
      _root.camera.scene.doQuit();
   };
}
bg.onRollOver = _root.useArrow;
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
