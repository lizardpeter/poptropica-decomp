function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",0,null,16777215,0,"squint",10,"goth",1,"goth",11,4,1,1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   _root.nextFrame();
}
function init()
{
   char.avatar.hideObtainedItems();
}
baseGround = 1719;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1037;
upLimit = 0;
downLimit = 1719;
roomName = "The Pit";
roomNo = 7;
hasItems = false;
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf",char1);
Chars.push(char1);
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
