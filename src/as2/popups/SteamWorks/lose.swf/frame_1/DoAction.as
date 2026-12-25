screen.btnTryAgain.onRelease = function()
{
   _root.char.loadScene("SteamBoss", 2737, 2410);
};
screen.btnGiveUp.onRelease = function()
{
   _root.char.loadScene("SteamTunnels", 2065, 2050);
};
screen._alpha = 0;
screen.onEnterFrame = function()
{
   if(this._alpha < 100)
   {
      this._alpha += 2;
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
