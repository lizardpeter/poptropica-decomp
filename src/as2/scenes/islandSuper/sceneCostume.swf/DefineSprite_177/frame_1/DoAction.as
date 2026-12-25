function init()
{
   if(!char.avatar.checkItem(53))
   {
      char1.talkyText = "So you want to be\na super hero, eh?";
      char1.targetFunction = function()
      {
         _root.takeClick._visible = true;
      };
      char1.sayFunction = function()
      {
         char1.sayFunction = function()
         {
            exitHit._visible = true;
            exitFake._visible = false;
            _root.takeClick._visible = false;
            char.avatar.getItem(53);
            _root.pickedItem = 53;
            _root.popup("getcard.swf");
            char1.sayFunction = null;
            char1.talkyText = "A super hero needs a\nsuper outfit! There's\nplenty to choose from.";
            char1.targetFunction = null;
         };
         _root.showSay(char1, "Along with a new suit,\nyou'll need this\nSuper Hero ID card.");
      };
      exitHit._visible = false;
      exitFake.onRelease = function()
      {
         _root.takeClick._visible = true;
         char.targetHor = true;
         char.targetVer = true;
         char.tracking = true;
         useTargetControl = true;
         char.targetPlayer = char1;
         char1.targeted = true;
      };
   }
   else
   {
      exitFake._visible = false;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16769649, 0, "squint", 1, "shadow2", 1, "tailor", "tailor", "tailor", 1, "scissors", 1, 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 15383296, "mannequin", 1, 1, "hero1", "bald", "hero1", "hero1", "hero1", 1, 1, "uBelt1");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 5586989, "mannequin", 1, 1, "hero2", "bald", "hero2", "hero2", "hero2", 1, 1, "uBelt2");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 15383296, "mannequin", 1, 1, "hero3", "bald", "hero3", "hero3", "hero3", "hero3", 1, "uBelt3");
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 5586989, "mannequin", 1, 1, "hero4", "bald", "hero4", "hero4", "hero4", "hero4", 1, "uBelt4");
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 5586989, "mannequin", 1, 1, "hero5", "bald", "hero5", "hero5", "hero5", "hero5", 1, "uBelt5");
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 1, null, 16046256, 5586989, "mannequin", 1, 1, "hero6", "bald", "hero6", "hero6", "hero6", "hero6", 1, "uBelt1");
   char7.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 422;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1752;
upLimit = 0;
downLimit = 480;
roomName = "The Costume Shop";
roomNo = 99;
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
var loader6 = new MovieClipLoader();
loader6.loadClip("char.swf", char6);
Chars.push(char6);
var loader7 = new MovieClipLoader();
loader7.loadClip("char.swf", char7);
Chars.push(char7);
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
