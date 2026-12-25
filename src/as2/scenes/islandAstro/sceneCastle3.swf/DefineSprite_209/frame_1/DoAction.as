function init()
{
   if(char.avatar.gender == 1)
   {
      title1 = "Sir";
   }
   else
   {
      title1 = "Lady";
   }
   knightName = title1 + " " + char.avatar.FunBrain_so.data.lastName;
   if(char.avatar.checkItem(1009))
   {
      loader3.unloadClip(char3);
      char1.interaction = "phrase";
      char2.interaction = "phrase";
      initMerlin();
   }
   else if(char.avatar.checkEvent("beatMordred"))
   {
      loader3.unloadClip(char3);
      char1.interaction = "phrase";
      char2.interaction = "phrase";
      winning = true;
      initMerlin();
   }
   else
   {
      loader4.unloadClip(char4);
      loader5.unloadClip(char5);
      loader6.unloadClip(char6);
      loader7.unloadClip(char7);
      if(char.avatar.checkItem(117))
      {
         char2.a3 = "Be brave, and good luck!";
      }
      else
      {
         char2.chatFunction3 = function()
         {
            char2.sayFunction = function()
            {
               char2.sayFunction = null;
               char2.chatFunction3 = null;
               char.avatar.getItem(117);
               _root.pickedItem = 117;
               _root.popup("getcard.swf");
               char2.a3 = "Be brave, and good luck!";
            };
         };
      }
      merlin.removeMovieClip();
   }
}
function init2()
{
   if(winning)
   {
      _root.takeClick._visible = true;
      char1.onPress();
      char1.sayFunction = function()
      {
         winText = "For your valiance in saving the\nprincess, I hereby knight you\n" + knightName + " of Arturus!";
         _root.manualSay(char1, winText);
         char1.sayFunction = function()
         {
            char1.sayFunction = null;
            if(char.avatar.checkEvent("astro_usedGuide"))
            {
               _root.trackCampaign("AstroKnightsGuide", "completedIslandWithGuide");
            }
            else
            {
               _root.trackCampaign("AstroKnightsGuide", "completedIslandWithoutGuide");
            }
            char.avatar.getItem(1009);
            _root.pickedItem = 1009;
            _root.popup("congrats.swf");
            _root.takeClick._visible = false;
         };
      };
   }
}
function initMerlin()
{
   merlin._x = merlin.tX = 1360;
   merlin._y = merlin.tY = 400;
   merlin.velX = 0;
   merlin.velY = 0;
   merlin.following = false;
   merlin.holdPosition = true;
   merlin.onRelease = function()
   {
      _root.manualSay(char, "Merlin suffered a bad\nblow, but the princess\nhad him repaired!");
   };
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16770993, 9525299, "squint", "astroKing", "beardMed2", 1, "astroKing", "astroKing", "astroKing", "astroKing", "septre", "astroKing", 1);
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16770993, 15893790, "open", "astroQueen", "beautyMark", 1, "astroQueen", "astroQueen", "astroQueen", 1, 1, 1, "astroQueen");
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "specific", 1, null, 16770993, 6710886, "squint", "rat", "goat1", "astroChance", "astroChance", "astroChance", "astroChance", "astroChance", 1, "astroChance", "astroChance");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 0, null, 16770993, 9525299, "squint", "astroPrincess", "astroPrincess", 1, "astroPrincess", "astroPrincess", "astroPrincess", 1, 1, 1, "astroPrincess");
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 7821111, 2891798, "squint", 1, 1, "redKnight", "bald", "redKnight", "redKnight", "redKnight", 1, 1, 1);
   char5.avatar.nextFrame();
   char5._xscale *= -1;
   char6.createNPC(0, 0, 0, 0, "specific", 1, null, 16770993, 15893790, "open", 1, 1, "blueKnight", "bald", "blueKnight", "blueKnight", "blueKnight", 1, 1, "blueKnight");
   char6.avatar.nextFrame();
   char6._xscale *= -1;
   char7.createNPC(0, 0, 0, 0, "specific", 1, null, 14851698, 4338204, "open", 1, 1, "greenKnight", "bald", "greenKnight", "greenKnight", "greenKnight", 1, "greenKnight", "greenKnight");
   char7.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 610;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1838;
upLimit = 0;
downLimit = 656;
roomName = "Castle Throne Room";
roomNo = 166;
hasItems = false;
createEmptyMovieClip("merlin", getNextHighestDepth());
merlin.loadMovie("popups/merlin.swf");
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
numChars = 7;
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
