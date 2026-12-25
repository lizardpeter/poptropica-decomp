function init()
{
   if(!char.avatar.checkEvent("DestroyedRabbot"))
   {
      delete char3.onEnterFrame;
      loader3.unloadClip(char3);
   }
   if(char.avatar.checkEvent("returnedCat"))
   {
      char1.q1 = "";
      char1.q2 = "Whiskers looks\nhappy to be home.";
      char1.a2 = "Yes, thank you so\nmuch for finding him!";
      char1.q3 = "Is there anything\nelse you need?";
      if(char.avatar.checkEvent("DestroyedRabbot"))
      {
         char1.a3 = "Nope. You've helped me\nand the whole town already!";
      }
      else
      {
         char1.a3 = "I'm okay, but this\ntown sure could\nuse some help!";
      }
      char1.avatar.mouthFrame = 18;
      char1.avatar.setParts();
   }
   else if(char.avatar.checkEvent("gotCat"))
   {
      char1.q3 = "<FONT COLOR='#015201'>I found your cat!</FONT>";
      char1.a3 = "Whiskers!!! Come here,\nyou little rascal!";
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char1.sayFunction = function()
            {
               char.avatar.getItem(40);
               _root.pickedItem = 40;
               _root.popup("getcard.swf");
               char.avatar.completeEvent("returnedCat");
               char1.q1 = "";
               char1.q2 = "Whiskers looks\nhappy to be home.";
               char1.a2 = "Yes, thank you so\nmuch for finding him!";
               char1.q3 = "Is there anything\nelse you need?";
               char1.a3 = "I'm okay, but this\ntown sure could\nuse some help!";
               char1.avatar.mouthFrame = 18;
               char1.avatar.setParts();
               char1.sayFunction = null;
            };
            _root.responding = true;
            _root.showSay(char1, "Thank you! I can't afford to\ngive you much, but maybe\nyou could use this crowbar.");
            char2.followPlayer(char1);
         };
         char1.chatFunction3 = null;
      };
   }
}
function init2()
{
   if(char.avatar.checkEvent("returnedCat"))
   {
      char2.followPlayer(char1);
      char2._x = char1._x;
      char2._y = char1._y;
      char2.ground = char1.ground;
   }
   else if(char.avatar.checkEvent("gotCat"))
   {
      char2.followPlayer(char);
      char2._x = char._x;
      char2._y = char._y;
      char2.ground = char.ground;
   }
   else
   {
      delete char2.onEnterFrame;
      loader2.unloadClip(char2);
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 0, null, 12025416, 5586989, "open", 19, 1, 1, 1, 3, 4, 1, "screwdriver", "clerk", 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 12562059, 12562059, "squint", "cat", 1, "cat", "cat", "bare", "bare", "cat", 1);
   char2.avatar.nextFrame();
   char2._xscale = char2._yscale = char2.charScale = 80;
   char2.interaction = "none";
   char3.createNPC(100, 100, 0, 0, "specific", 1, null, 16769649, 15383296, "open", 15, 1, 1, 7, 26, 1, 1, 1);
   char3.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 643;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1397;
upLimit = 0;
downLimit = 698;
roomName = "Charlies Store";
roomNo = 84;
hasItems = false;
_root.makeBackground();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("creature.swf", char2);
Chars.push(char2);
var loader3 = new MovieClipLoader();
loader3.loadClip("char.swf", char3);
Chars.push(char3);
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
