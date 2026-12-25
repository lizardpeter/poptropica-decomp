function init()
{
   char.avatar.hideObtainedItems();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1200;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2600;
upLimit = 0;
downLimit = 950;
roomName = "Aircraft Graveyard";
roomNo = 2;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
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
