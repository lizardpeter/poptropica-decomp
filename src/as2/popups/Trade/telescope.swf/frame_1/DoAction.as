var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
stop();
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("target");
};
_root.popupClose.btnClose.onRollOver = _root.useArrow;
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
