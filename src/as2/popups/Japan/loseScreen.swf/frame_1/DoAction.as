function fadeIn()
{
   _root.ninjaMenu._alpha -= 5;
   this._alpha += 5;
   if(this._alpha >= 100)
   {
      delete this.onEnterFrame;
   }
}
stop();
this._alpha = -50;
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
