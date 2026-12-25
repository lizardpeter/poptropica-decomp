function init()
{
   if(char.avatar.checkEvent("passedSpyglass"))
   {
      char1._x = char1.targetX = 850;
      char1._y = char1.ground = 550;
      char1.avatar.itemFrame = "clipboard";
      char1.avatar.item.gotoAndStop("clipboard");
      char1.interaction = "phrase";
      if(char.avatar.checkItem(60))
      {
         char1.talkyText = "With that suit you'll\nbe nearly invisible.";
      }
      else
      {
         char1.talkyText = "Welcome to my lab.\nI'm the scientist\nfor secret operations.";
         char1.sayFunction = function()
         {
            _root.manualSay(char1, "I've just completed\nmy latest invention:\nthe chameleon suit.");
            char1.sayFunction = function()
            {
               char.avatar.getItem(60);
               _root.pickedItem = 60;
               _root.popup("getcard.swf");
               char1.talkyText = "With that suit you'll\nbe nearly invisible.";
               char1.sayFunction = null;
            };
         };
      }
   }
   else
   {
      char1.chatFunction3 = function()
      {
         _root.popup("spyexam.swf", true);
      };
   }
}
function init2()
{
}
function passExam()
{
   char.avatar.completeEvent("passedSpyglass");
   _root.manualSay(char1, "I see that Director D.\nhas sent you.\nMeet me upstairs.");
   _root.takeClick._visible = true;
   char1.isChar = true;
   char1.sayFunction = function()
   {
      char1.clickClipTarget(doorTarget);
   };
   doorTarget.targetFunction = function()
   {
      char1._visible = false;
      _root.takeClick._visible = false;
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 5987163, "open", 16, 1, "funGlass1", 10, "SS", "SS", 1, "pointer", "labCoat", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16777215, 0, "mannequin", 1, 1, "funGlasses1", "bald", 1, 2, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 0, null, 16777215, 0, "mannequin", 1, 1, "funGlasses2", "bald", 1, 2, 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char3._xscale *= -1;
   char4.createNPC(0, 0, 0, 0, "specific", 0, null, 16777215, 0, "mannequin", 1, 1, "funGlasses3", "bald", 1, 2, 1, 1, 1, 1);
   char4.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 1112;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1497;
upLimit = 0;
downLimit = 1177;
roomName = "Spyglass Eyewear";
roomNo = 16;
hasItems = false;
btnInventions.onRollOver = _root.useArrow;
btnInventions.onRelease = function()
{
   char.clickClipTarget(this);
   char1.checkHits = true;
   char1.talkyText = "These are all just prototypes.\nAll of my working inventions have\nbeen given to other agents.";
   char.interaction = "statement";
   _root.hideSay(char1);
   char.engaged = false;
   char1.targetHor = true;
   char1.targetVer = true;
   char1.tracking = true;
   char1.targetPlayer = char;
};
var bgBitmap = new flash.display.BitmapData(rightLimit, downLimit, false, 4294967295.0);
bg.attachBitmap(bgBitmap, bg.getNextHighestDepth());
bgBitmap.draw(bgVector);
bgVector._visible = false;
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
