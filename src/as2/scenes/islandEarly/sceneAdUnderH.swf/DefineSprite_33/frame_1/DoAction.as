function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 815;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1000;
upLimit = 0;
downLimit = 830;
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
