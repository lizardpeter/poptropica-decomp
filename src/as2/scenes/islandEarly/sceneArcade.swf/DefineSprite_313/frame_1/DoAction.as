function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 760;
gravity = 1.5;
leftLimit = 0;
rightLimit = 796;
upLimit = 0;
downLimit = 782;
roomName = "Arcade";
roomNo = 11;
hasItems = false;
useTargetControl = true;
common = true;
chatRoom = true;
red5 = true;
mmoRoomName = "Arcade";
startX = 400;
startY = 354;
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
