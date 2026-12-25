var stageWidth = com.poptropica.models.PopModelConst.gameplayWidth;
var stageHeight = com.poptropica.models.PopModelConst.gameplayHeight;
stop();
_root.pointer.gotoAndStop("loading");
this.onEnterFrame = function()
{
   if(this._framesloaded > 0)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
