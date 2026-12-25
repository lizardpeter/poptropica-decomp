function init()
{
   if(_root.camera.scene.loseType == 2)
   {
      msg.gotoAndStop(2);
   }
   btnStart.onRelease = function()
   {
      _root.camera.scene.startPrizeGame();
   };
   btnCancel.onRelease = function()
   {
      _root.camera.scene.cancelGame();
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
