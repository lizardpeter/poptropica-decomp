function initchars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char._xscale *= -1;
   nextFrame();
}
stop();
baseGround = char._y;
gravity = 1.5;
char._alpha = 0;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(char.loadingFinished)
   {
      delete this.onEnterFrame;
      initchars();
      removeMovieClip(loadCheck);
   }
};
