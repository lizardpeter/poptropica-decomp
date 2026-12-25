function init()
{
   if(char.avatar.checkItem(22))
   {
      char1.q3 = "<FONT COLOR='#015201'>I have your phonograph!</FONT>";
      char1.a3 = "I was so worried! Thank\nyou for returning it.";
      char1.chatFunction3 = function()
      {
         char1.sayFunction = function()
         {
            char.avatar.completeEvent("returnedPhonograph");
            char.avatar.deleteItem(22);
            _root.pickedItem = 22;
            _root.giveTarget = char1;
            _root.popup("givecard.swf");
            char1.giveFunction = function()
            {
               char1.action("celebrate");
               phonograph.nextFrame();
               _root.navBar.btnTime.gotoAndPlay("start");
            };
            char1.interaction = "chat";
            char1.q2 = "What is a phonograph, anyway?";
            char1.a2 = "It's an invention of mine\nthat records and plays sounds.";
            char1.q3 = "Is there anything\nelse you need?";
            char1.a3 = "I'm all set. Thanks for\nreturning my phonograph!";
            char1.sayFunction = null;
         };
         char1.chatFunction3 = null;
      };
   }
   else if(char.avatar.checkEvent("returnedPhonograph"))
   {
      phonograph.nextFrame();
      char1.interaction = "chat";
      char1.q2 = "What is a phonograph, anyway?";
      char1.a2 = "It's an invention of mine\nthat records and plays sounds.";
      char1.q3 = "Is there anything\nelse you need?";
      char1.a3 = "I'm all set. Thanks for\nreturning my phonograph!";
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, norm, 16771210, 5586989, "squint", 14, 1, 1, 44, "edison", "edison", 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "specific", 1, norm, 16769649, 3355443, "open", "leo", "mustache1", "edworker4", 44, "edworker2", "bartholdi", 1, 1, "apron");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, norm, 16769649, 13014793, "open", 16, 1, "edworker5", 44, "edworker1", "bartholdi", 1, 1, "apron");
   char3.avatar.nextFrame();
   char4.createNPC(100, 100, 0, 0, "specific", 1, norm, 16769649, 10066329, "squint", "rat", 1, "franklin", 44, "edison", "van", 1, 1, "apron");
   char4.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 815;
gravity = 1.5;
leftLimit = 0;
rightLimit = 2003;
upLimit = 0;
downLimit = 904;
roomName = "Edison Workshop Inside";
roomNo = 44;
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
var loader3 = new MovieClipLoader();
loader3.loadClip("char.swf", char3);
Chars.push(char3);
var loader4 = new MovieClipLoader();
loader4.loadClip("char.swf", char4);
Chars.push(char4);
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
