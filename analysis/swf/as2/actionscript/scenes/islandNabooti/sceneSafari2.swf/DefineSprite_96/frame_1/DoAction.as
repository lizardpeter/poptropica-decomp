function init()
{
   computer.hitArea = computerHit;
   computer2.hitArea = computerHit2;
   computer.onRollOver = computer2.onRollOver = _root.useArrow;
   computer.onRelease = computer2.onRelease = function()
   {
      char.clickClipTarget(this);
   };
   computer.targetFunction = computer2.targetFunction = function()
   {
      _root.popup("nabootiweb.swf");
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,null,7821111,2891798,"squint",18,1,1,"africanLady3","africanLady3","africanLady3",1,1,"africanLady3",1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   _root.nextFrame();
}
baseGround = 522;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1310;
upLimit = 0;
downLimit = 562;
roomName = "Safari Internet Cafe";
roomNo = 130;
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
