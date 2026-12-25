lightOverlay.onEnterFrame = function()
{
   this._xscale = this._yscale = Math.random() * 5 + 100;
};
if(_root.avatar.checkEvent("trade_usedCandle"))
{
   textCover._visible = false;
   lightOverlay.nextFrame();
}
