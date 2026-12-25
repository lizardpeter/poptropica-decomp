function init()
{
   if(char.avatar.checkItem(1009))
   {
      char1.talkyText = "Thank you, brave knight!";
   }
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200,200,0,0,"specific",1,null,16770993,4338204,"open",14,1,1,"astroServant2","astroServant2","astroServant2",1,"lute",1,1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 972;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2095;
upLimit = 0;
downLimit = 1012;
roomName = "Castle Foyer";
roomNo = 165;
hasItems = false;
_root.makeBackground();
var Chars = new Array();
numChars = 1;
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
