screen.btnTryAgain.onRelease = function()
{
   _root.char.loadScene("MountOlympus3", 870, 1147);
};
screen.btnGiveUp.onRelease = function()
{
   _root.char.loadScene("MountOlympus2", 258, 1165);
};
screen._alpha = 0;
screen.onEnterFrame = function()
{
   if(this._alpha < 100)
   {
      this._alpha += 10;
   }
   else
   {
      delete this.onEnterFrame;
   }
};
screen.bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
screen.btnTryAgain.onRollOver = screen.btnGiveUp.onRollOver = _root.useArrow;
