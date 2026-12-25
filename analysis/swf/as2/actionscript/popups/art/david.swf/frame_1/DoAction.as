stop();
btnClose.onRelease = function()
{
   _root.unPauseGame();
   this._parent.removeMovieClip();
};
blue.onPress = function()
{
};
blue.useHandCursor = false;
this.onEnterFrame = function()
{
   if(this._framesloaded > 0)
   {
      nextFrame();
   }
};
