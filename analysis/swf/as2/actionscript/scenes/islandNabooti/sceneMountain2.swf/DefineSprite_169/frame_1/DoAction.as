function init()
{
   if(char.avatar.checkItem(71) || char.avatar.checkItem(1007))
   {
      item71._visible = false;
      item71.id = null;
   }
   if(char.avatar.checkItem(88))
   {
      item88._visible = false;
      item88.id = null;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1290;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2666;
upLimit = 0;
downLimit = 1222;
roomName = "Mountain of the Moon 2";
roomNo = 119;
hasItems = false;
_root.makeBackground();
var Chars = new Array();
numChars = 0;
var loader = new MovieClipLoader();
loader.loadClip("char.swf",char);
Chars.push(char);
i = 1;
while(i <= numChars)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf",this["char" + i]);
   Chars.push(this["char" + i]);
   i++;
}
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
