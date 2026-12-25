function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 400;
gravity = 1.5;
leftLimit = 0;
rightLimit = 776;
upLimit = 0;
downLimit = 480;
ad = true;
roomName = "Ad Underground Horizontal";
_root.makeBackground();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(char.loadingFinished)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
};
