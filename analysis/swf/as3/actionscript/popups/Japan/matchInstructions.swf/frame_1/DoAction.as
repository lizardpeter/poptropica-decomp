function fadeIn()
{
   this._alpha += 10;
   if(this._alpha >= 100)
   {
      delete this.onEnterFrame;
   }
}
stop();
_root.useArrow();
this._alpha = 0;
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      delete this.onEnterFrame;
      if(_root.camera.scene.lostMatch)
      {
         gotoAndStop("lost");
      }
      else if(_root.camera.scene.wonMatch)
      {
         gotoAndStop("won");
      }
      else
      {
         nextFrame();
      }
      onEnterFrame = fadeIn;
   }
};
