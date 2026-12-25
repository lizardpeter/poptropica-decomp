function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char.avatar.hideObtainedItems();
}
baseGround = 830;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2456;
upLimit = 0;
downLimit = 876;
roomName = "Temple Treasure Room";
roomNo = 29;
hasItems = false;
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
