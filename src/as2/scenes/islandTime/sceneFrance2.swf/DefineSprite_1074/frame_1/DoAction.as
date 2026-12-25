function init()
{
   if(char.avatar.checkItem(26))
   {
      char1.q3 = "<FONT COLOR='#015201'>I have your study model!</FONT>";
      char1.a3 = "My study model! Thank\nyou for returning it!";
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char.avatar.completeEvent("returnedStatuette");
            completed = true;
            char.avatar.deleteItem(26);
            _root.pickedItem = 26;
            _root.giveTarget = char1;
            _root.popup("givecard.swf");
            char1.giveFunction = function()
            {
               char1.action("celebrate");
               statue.nextFrame();
               _root.navBar.btnTime.gotoAndPlay("start");
            };
            char1.interaction = "chat";
            char1.q2 = "Tell me about\nthe study model.";
            char1.a2 = "It's the original sculpture\nI made as a reference\nfor the statue.";
            char1.q3 = "Is there anything\nelse you need?";
            char1.a3 = "Thank you for returning\nthe model. You've saved\nthis project!";
            char2.talkyText = "Break's over. Time\nto get back to work.";
            char2.avatar.gotoAndPlay("stand");
            char2.Static = false;
            char2.maxRight = char2._x + 200;
            char2.maxLeft = char2._x - 200;
            char1.sayFunction = null;
         };
         char1.chatFunction3 = null;
      };
   }
   if(char.avatar.checkEvent("returnedStatuette"))
   {
      statue.nextFrame();
      completed = true;
      char1.interaction = "chat";
      char1.q2 = "Tell me about\nthe study model.";
      char1.a2 = "It's the original sculpture\nI made as a reference\nfor the statue.";
      char1.q3 = "Is there anything\nelse you need?";
      char1.a3 = "Thank you for returning\nthe model. You've saved\nthis project!";
      char2.talkyText = "Break's over. Time\nto get back to work.";
      char2.Static = false;
      char2.maxRight = char2._x + 200;
      char2.maxLeft = char2._x - 200;
   }
   else
   {
      char2.avatar.gotoAndPlay("sit");
   }
   createEmptyMovieClip("griefCheck", getNextHighestDepth());
   griefCheck.onEnterFrame = function()
   {
      if(Math.random() * 31 * 2 < 1 && !char1.engaged && !completed)
      {
         char1.action("grief");
      }
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, norm, 16771210, 5586989, "open", "rat", "beardShort4", 1, "bartholdi", "bartholdi", "bartholdi", 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, norm, 16769649, 10971664, "squint", "rat", "mustache1", 1, 44, "edison", "van", 1, "mallet", "apron");
   char2.avatar.nextFrame();
   char2._xscale *= -1;
   _root.nextFrame();
}
baseGround = 980;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2023;
upLimit = 0;
downLimit = 1018;
roomName = "Statue of Liberty Workshop";
roomNo = 49;
hasItems = false;
var bgBitmap = new flash.display.BitmapData(rightLimit, downLimit, false, 4294967295.0);
bg.attachBitmap(bgBitmap, bg.getNextHighestDepth());
bgBitmap.draw(bgVector);
bgVector._visible = false;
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
