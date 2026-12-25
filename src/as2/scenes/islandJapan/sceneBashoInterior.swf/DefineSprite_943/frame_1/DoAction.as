function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16639670, 8421504, "open", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", "MTHbasho", 1, "bambooCane", 1, "MTHbasho");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("japan_finalTraining") || char.avatar.checkEvent("japan_wonSumo"))
   {
      char1._visible = false;
      delete char1.onPress;
      delete char1.onRollOver;
   }
   else if(char.avatar.checkItem(parchmentNum))
   {
      char1.interaction = "chat";
      char1.q1 = "Can you help me?";
      char1.a1 = "Perhaps a haiku would\naid you in your quest.";
      char1.q2 = "I don’t have time for a haiku.\nI need to rescue my friends\nfrom the samurai!";
      char1.a2 = "Haiku can open many\ndoors, my young friend.";
      char1.q3 = "Whatever. Do you know\nwhere I can find the\nninja master Basho?";
      char1.a3 = "You seek the mighty Basho?\nWhy, I believe Basho was just\nin town buying eggs!";
      char1.askFunction1 = char1.askFunction2 = char1.askFunction3 = function()
      {
         if(!char.avatar.checkEvent("japan_talkedToBasho"))
         {
            char1.action("laugh");
            char.avatar.completeEvent("japan_talkedToBasho");
         }
      };
   }
   else
   {
      char1.interaction = "phrase";
      char1.talkyText = "Pardon me, young friend,\nbut I am in the middle\nof writing a haiku.";
   }
}
function init2()
{
}
gardenBookNum = 300;
frogBookNum = 301;
glassesNum = 302;
kimonoNum = 303;
grapplingHookNum = 304;
throwingStarsNum = 305;
smokeBombsNum = 306;
ninjaOutfitsNum = 307;
boStaffNum = 308;
shukoNum = 309;
bonsaiScissorNum = 310;
rottenFishNum = 311;
amuletNum = 312;
mortarNum = 313;
parchmentNum = 314;
bettingSlipNum = 315;
haikuNum = 316;
medalNum = 1019;
baseGround = 581;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Basho Interior";
roomNo = 452;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
