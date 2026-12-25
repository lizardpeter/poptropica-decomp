function init()
{
   if(char.avatar.checkEvent("beatBoss2"))
   {
      char1.talkyText = "Thanks. We'll take\nit from here.";
      char2.talkyText = "That was some quick\nthinking! Well done.";
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "specific", 0, null, 16113564, 0, "open", 19, 1, "policeman", 20, "policeman", "policeman", 1, 1, 1, "policeman");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 7163943, "open", "prisoner4", "sideBurns", "policeman", 44, "policeman", "policeman", 1, 1, 1, "policeman");
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 620;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2702;
upLimit = 0;
downLimit = 866;
roomName = "Subway Station";
roomNo = 95;
hasItems = false;
lightFlicker.onEnterFrame = function()
{
   if(Math.random() * 15 < 1)
   {
      this.play();
   }
};
_root.makeBackground(fgVector, this, fg);
_root.makeBackground();
var Chars = new Array();
numChars = 2;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numChars; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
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
