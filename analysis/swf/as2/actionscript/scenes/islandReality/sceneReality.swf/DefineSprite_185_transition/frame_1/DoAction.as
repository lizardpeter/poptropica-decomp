stop();
this.onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
_global.RealityTV.introDone("transition");
this.onEnterFrame = function()
{
   if(_global.RealityTV.model.charLoadingComplete)
   {
      _global.RealityTV.introDone("transition");
      this.play();
      this.onEnterFrame = null;
   }
};
