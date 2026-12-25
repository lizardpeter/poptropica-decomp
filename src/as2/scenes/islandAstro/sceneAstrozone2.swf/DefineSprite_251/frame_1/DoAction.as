function init()
{
   if(char.avatar.checkEvent("madeRocket"))
   {
      char1.talkyText = "Good luck. May the\nstars be your guide.";
   }
   else
   {
      char1.sayFunction = function()
      {
         char1.interaction = "chat";
         _root.showChat(char);
         _root.loadChat(char1);
         char1.sayFunction = null;
      };
      char1.chatFunction3 = function()
      {
         if(!char.avatar.checkEvent("allowedRocket"))
         {
            char.avatar.completeEvent("allowedRocket");
         }
         char1.sayFunction = function()
         {
            _root.manualSay(char, "Great! Thanks!");
            char1.sayFunction = null;
         };
      };
   }
}
function init2()
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 6930983, 4092438, "open", 1, "astroAlien", 1, "astroAlien5", "astroZone", "astroZone", 1, 1, 1, "astroZone");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 6930983, 4092438, "open", "astroAlien4", "astroAlien", 1, "astroAlien4", "astroAlien4", "astroAlien4", 1, 1, 1, "astroAlien");
   char2.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 760;
gravity = 0.8;
leftLimit = 0;
rightLimit = 1000;
upLimit = 0;
downLimit = 787;
roomName = "Astrozone Interior";
roomNo = 163;
hasItems = false;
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
