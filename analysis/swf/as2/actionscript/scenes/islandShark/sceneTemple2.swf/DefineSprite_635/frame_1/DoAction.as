function init()
{
   char.avatar.hideObtainedItems();
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,norm,16769649,3355443,"closed","batman",1,"batman",31,"batman","batman","batman",1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 1468;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3892;
upLimit = 0;
downLimit = 1492;
roomName = "Temple Dungeon";
roomNo = 28;
hasItems = false;
fg.swapDepths(10000);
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
