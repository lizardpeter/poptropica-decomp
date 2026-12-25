stop();
char._alpha = 0;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(char.loadingFinished)
   {
      char.createBackPlayer();
      char.avatar.nextFrame();
      char._xscale *= -1;
      nextFrame();
      delete this.onEnterFrame;
   }
};
