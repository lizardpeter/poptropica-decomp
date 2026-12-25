function init()
{
   char.avatar.hideObtainedItems();
   char5.avatar.gotoAndPlay("sit");
   if(char.avatar.checkItem(28))
   {
      char1.q3 = "<FONT COLOR='#015201'>I found the Peace Medal!</FONT>";
      char1.a3 = "Excellent! You must\nhave keen eyes!";
      char2.interaction = "phrase";
      char2.talkyText = "You have the Peace Medal?\nPlease take it to Lewis!";
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char.avatar.deleteItem(28);
            char.avatar.completeEvent("returnedMedal");
            _root.pickedItem = 28;
            _root.giveTarget = char1;
            _root.popup("givecard.swf");
            char1.giveFunction = function()
            {
               char1.action("celebrate");
               _root.navBar.btnTime.gotoAndPlay("start");
            };
            char1.interaction = "chat";
            char1.a2 = "We're on an expedition to the west.";
            char1.q3 = "Is there anything\nelse you need?";
            char1.a3 = "No, Thank you! We'll offer\nthis medal as a gift to\nthe Nez Perce Indians.";
            char2.interaction = "chat";
            char2.q3 = "Is there anything\nelse you need?";
            char2.a3 = "No, Thank you! We'll offer\nthis medal as a gift to\nthe Nez Perce Indians.";
            char5.talkyText = "I'm York, Clark's servant.";
            char1.sayFunction = null;
         };
         char1.chatFunction3 = null;
      };
   }
   else if(char.avatar.checkEvent("returnedMedal"))
   {
      char5.talkyText = "I'm York, Clark's servant.";
      char1.interaction = "chat";
      char1.a2 = "We're on an expedition to the west.";
      char1.q3 = "Is there anything\nelse you need?";
      char1.a3 = "No, Thank you! We'll offer\nthis medal as a gift to\nthe Nez Perce Indians.";
      char2.interaction = "chat";
      char2.q3 = "Is there anything\nelse you need?";
      char2.a3 = "No, Thank you! We'll offer\nthis medal as a gift to\nthe Nez Perce Indians.";
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, norm, 16769649, 10053120, "open", 2, 1, "lewis", "lewis", "lewis", "lewis", 1, "lewisRifle", 1, "lewis");
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, norm, 16769649, 10053120, "open", 14, 1, 1, "clark", "clark", "lewis", 1, "clarkTelescope", 1, "clark");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, norm, 16769649, 3355443, "squint", "rat", "beardShort3", 1, "toussaint", "toussaint", "lewis", 1, "lewisRifle", 1, "sacagawea");
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 0, norm, 12747604, 3355443, "open", 19, 1, 1, "sacagawea", "sacagawea", "sacagawea", "sacagawea", 1, 1, "sacagawea");
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, norm, 10844212, 3355443, "squint", 14, 1, 1, "york", "york", "lewis", "york", "lewisRifle", 1, "york");
   char5.avatar.nextFrame();
   char5._xscale *= -1;
   _root.nextFrame();
}
baseGround = 1400;
gravity = 1.5;
leftLimit = 0;
rightLimit = 3191;
upLimit = 0;
downLimit = 1186;
roomName = "Lewis and Clark";
roomNo = 57;
hasItems = false;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
var loader1 = new MovieClipLoader();
loader1.loadClip("char.swf", char1);
Chars.push(char1);
var loader2 = new MovieClipLoader();
loader2.loadClip("char.swf", char2);
Chars.push(char2);
var loader3 = new MovieClipLoader();
loader3.loadClip("char.swf", char3);
Chars.push(char3);
var loader4 = new MovieClipLoader();
loader4.loadClip("char.swf", char4);
Chars.push(char4);
var loader5 = new MovieClipLoader();
loader5.loadClip("char.swf", char5);
Chars.push(char5);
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
