function init()
{
   char.avatar.hideObtainedItems();
   char.avatar.itemFrame = "torch";
   char.avatar.setParts();
   char.avatar.item.flame._xscale = char.avatar.item.flame._yscale = 120;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2300;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2800;
upLimit = 0;
downLimit = 2200;
roomName = "Viking Cave";
roomNo = 65;
hasItems = false;
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
this.createEmptyMovieClip("loadCheck",1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      removeMovieClip(loadCheck);
   }
   var _loc2_ = 0;
   while(_loc2_ < Chars.length)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_,1);
      }
      _loc2_ = _loc2_ + 1;
   }
};
