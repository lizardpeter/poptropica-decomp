function init()
{
   char1.action("duck");
   if(!char.avatar.checkItem(64))
   {
      char1.talkyText = "Come see me after\nyou talk to Director D.";
      char1.sayFunction = function()
      {
         char1.action("duck");
      };
   }
   else if(char.avatar.checkEvent("gotClue4"))
   {
      char1.talkyText = "I'm keeping an\neye on the Bistro.";
      char1.sayFunction = function()
      {
         char1.action("duck");
      };
   }
   else
   {
      char1.sayFunction = function()
      {
         char1.sayFunction = function()
         {
            char1.action("duck");
         };
         char.avatar.completeEvent("gotClue4");
         _root.clueNum = 4;
         _root.popup("spydecoder.swf");
         char1.talkyText = "I'm keeping an\neye on the Bistro.";
      };
   }
   createEmptyMovieClip("glanceCheck", getNextHighestDepth());
   glanceCheck.onEnterFrame = function()
   {
      if(Math.random() * 60 < 1)
      {
         char1.avatar.head.eyes.pupils.gotoAndPlay("glance1");
         char1.avatar.head.eyes.gotoAndStop("squint");
         char3.avatar.head.eyes.pupils.gotoAndPlay("glance1");
         char3.avatar.head.eyes.gotoAndStop("squint");
         char4.avatar.head.eyes.pupils.gotoAndPlay("glance1");
         char4.avatar.head.eyes.gotoAndStop("squint");
      }
   };
   char3.action("duck");
   char3.sayFunction = function()
   {
      char3.action("duck");
   };
   char4.action("duck");
   if(char.avatar.checkItem(69))
   {
      char4.talkyText = "Good luck making\nsense of that letter!";
      char4.sayFunction = function()
      {
         char4.action("duck");
      };
   }
   else
   {
      char4.sayFunction = function()
      {
         char4.sayFunction = function()
         {
            char4.action("duck");
         };
         char.avatar.getItem(69);
         _root.pickedItem = 69;
         _root.popup("getcard.swf");
         char4.talkyText = "Good luck making\nsense of that letter!";
      };
   }
}
function init2()
{
   if(!char.avatar.checkEvent("beatSpy"))
   {
      createEmptyMovieClip("laserCheck", getNextHighestDepth());
      laserCheck.onEnterFrame = function()
      {
         if(Math.random() * 90 < 1 && Math.abs(char._x - char2._x) < 300 && Math.abs(char._y - char2._y) < 100 && !char2.engaged)
         {
            this.onEnterFrame = function()
            {
               if(!char2.engaged && Math.random() * 60 < 1 && char2.charState == "stand")
               {
                  char2.action("grief");
               }
            };
            laser.startLaser(char2);
            char2.action("grief");
            char2.targetX = char2.maxLeft = char2.maxRight = char2._x;
            char2.avatar.hair._visible = false;
            char2.avatar.mouthFrame = "distressedMom";
            char2.talkyText = "I'm baaaaald!\nWhat happened!?";
         }
      };
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 10971664, "open", "fisherman", "beardShort1", 1, "camoHat", "camoShirt", "camoPants", 1, 1, 1, "camoBelt");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(200, 200, 0, 0, "random", undefined, "both");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 5987163, 5987163, "squint", 2, 1, 1, "agentGuy", "agent2", 1, 1, 1, 1, "agentBelt");
   char3.avatar.nextFrame();
   char3._xscale *= -1;
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 7687718, 0, "open", "fisherman", 1, 1, "camoHat", "camoShirt", "camoPants", 1, 1, 1, "camoBelt");
   char4.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2700;
gravity = 1.5;
leftLimit = 0;
rightLimit = 4990;
upLimit = 0;
downLimit = 2700;
roomName = "Spy Towers 1";
roomNo = 66;
hasItems = false;
var translateMatrix = new flash.geom.Matrix();
var bgBitmap = new flash.display.BitmapData(2800, downLimit, false, 4294967295.0);
var bgBitmap2 = new flash.display.BitmapData(rightLimit - 2800, downLimit, false, 4294967295.0);
var half1 = bg.createEmptyMovieClip("half1", bg.getNextHighestDepth());
var half2 = bg.createEmptyMovieClip("half2", bg.getNextHighestDepth());
bg.half1.attachBitmap(bgBitmap, bg.half1.getNextHighestDepth());
bg.half2.attachBitmap(bgBitmap2, bg.half2.getNextHighestDepth());
translateMatrix.translate(-2800, 0);
bgBitmap.draw(bgVector);
bgBitmap2.draw(bgVector, translateMatrix);
bgVector._visible = false;
bg.half2._x = 2799;
var Chars = new Array();
numChars = 4;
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
