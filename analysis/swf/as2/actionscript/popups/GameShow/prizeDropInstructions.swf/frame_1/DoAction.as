function init()
{
   btnStart.onRelease = function()
   {
      _root.camera.scene.startPrizeGame();
   };
}
_root.useArrow();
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
