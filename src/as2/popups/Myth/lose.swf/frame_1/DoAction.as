screen.btnTryAgain.onRelease = function()
{
   _root.char.loadScene("Styx", 259, 376);
};
screen.btnGiveUp.onRelease = function()
{
   _root.char.loadScene("HadesPit2", 258, 1360);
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
