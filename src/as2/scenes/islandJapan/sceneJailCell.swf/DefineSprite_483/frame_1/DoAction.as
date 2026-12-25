function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 6904907, "open", "MTHprisoner", "MTHprisoner", 1, "MTHprisoner", "MTHprisoner", "MTHprisoner", 1, 1, "MTHprisoner", "MTHprisoner");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(!char.avatar.checkEvent("japan_wentToJail"))
   {
      char.avatar.completeEvent("japan_wentToJail");
      char1.interaction = "chat";
      char1.q1 = "Where am I?";
      char1.a1 = "You’re in jail!\nMaximum security.";
      char1.q2 = "Is there any way out?";
      char1.a2 = "I’ve been here 20 years\nand I’ve tried everything.\nThere’s no escape.";
      char1.q3 = "We’ll see about that.";
      char1.a3 = "Trust me, kid. Make yourself\ncomfortable, because you’ll be\nhere a long time.";
   }
   else
   {
      char1.interaction = "phrase";
      char1.talkyText = prisonerTalkyText[Math.floor(Math.random() * prisonerTalkyText.length)];
   }
}
function init2()
{
}
baseGround = 495;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Jail Cell";
roomNo = 459;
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
passportNum = 317;
medalNum = 1019;
prisonerTalkyText = ["Thank goodness you’re back!\nI was so lonely…", "Fine. Keep leaving me here.\nSee if I care.", "I don’t know who’s got it worse:\nme, for staying trapped in here all these\nyears, or you, for escaping so many times\nand managing to get caught again!", "Enough is enough.\nIn or out... \nmake up your mind!", "You’re the worst cellmate I’ve\never had. And my last cellmate\nwas a mouse!"];
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
