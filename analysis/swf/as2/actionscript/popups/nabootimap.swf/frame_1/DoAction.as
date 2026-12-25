var stageWidth = com.poptropica.models.PopModelConst.gameplayWidth;
var stageHeight = com.poptropica.models.PopModelConst.gameplayHeight;
stop();
_root.useArrow();
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
popupBack.onRollOver = function()
{
};
