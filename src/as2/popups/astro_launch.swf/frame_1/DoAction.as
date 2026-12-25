var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
stop();
this.onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
