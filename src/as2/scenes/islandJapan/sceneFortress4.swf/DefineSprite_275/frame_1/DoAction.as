function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 0, "casual", "HunterGiveUp", 1, "MTHsamurai01", 1, "MTHsamurai01", "MTHsamurai01", 1, "naginata", 1, "MTHsamurai01");
   char1.avatar.nextFrame();
   char1._xscale *= -1;
   char2.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 0, "open", "HunterGiveUp", 1, "MTHsamurai02", 1, "MTHsamurai01", "MTHsamurai01", 1, "samuraiSpear", 1, "MTHsamurai01");
   char2.avatar.nextFrame();
   char3.createNPC(0, 100, 0, 0, "specific", 1, null, 13806194, 0, "casual", "HunterGiveUp", 1, "MTHsamurai01", 1, "MTHsamurai01", "MTHsamurai01", 1, "naginata", 1, "MTHsamurai01");
   char3.avatar.nextFrame();
   char4.createNPC(200, 200, 0, 0, "specific", 1, null, 13806194, 0, "open", "HunterGiveUp", 1, "MTHsamurai02", 1, "MTHsamurai01", "MTHsamurai01", 1, "samuraiSpear", 1, "MTHsamurai01");
   char4.avatar.nextFrame();
   char5.createNPC(200, 0, 0, 0, "specific", 1, null, 13806194, 0, "casual", "HunterGiveUp", 1, "MTHsamurai01", 1, "MTHsamurai01", "MTHsamurai01", 1, "naginata", 1, "MTHsamurai01");
   char5.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   initBlocks();
   sharedContent.initEnemyAI();
   if(char.avatar.checkEvent("japan_startedLevel6"))
   {
      doorKey._visible = false;
      doorLock._visible = false;
   }
   else
   {
      sharedContent.initDoorKey();
      doorChar.coordinates = new Object();
      doorChar.isPlayer = true;
      doorChar.talkHeight = 150;
      doorPassFunction = doHaiku;
   }
   for(c = 1; c <= 2; c++)
   {
      candle = this["candle" + c];
      viewArea = this["viewArea" + c];
      sharedContent.setLight(candle, viewArea);
   }
   if(char.avatar.checkEvent("japan_gotHaiku3"))
   {
      Haiku3._visible = false;
      delete Haiku3.onEnterFrame;
   }
   if(!char.avatar.checkEvent("japan_startedLevel5"))
   {
      char.avatar.completeEvent("japan_startedLevel5");
   }
}
function init2()
{
   shooter0.init(1, 500);
   shooter1.init(-1, 800);
}
function doHaiku()
{
   doorLock._visible = false;
   _root.takeClick._visible = true;
   _root.manualSay(doorChar, "What's the password?");
   doorChar.sayFunction = function()
   {
      delete this.sayFunction;
      if(char.avatar.checkEvent("japan_gotHaiku1") && char.avatar.checkEvent("japan_gotHaiku2") && char.avatar.checkEvent("japan_gotHaiku3"))
      {
         char.avatar.completeEvent("japan_startedLevel6");
         _root.manualSay(char, "In my new clothing\nI feel so different, I must\nLook like someone else.");
         char.sayFunction = function()
         {
            _root.manualSay(doorChar, "Enter.");
            doorChar.sayFunction = function()
            {
               char.exitRoom(doorExit);
            };
         };
      }
      else
      {
         _root.manualSay(char, "Uh oh! I haven't\nfound all the pieces\nof the password yet.");
         _root.takeClick._visible = false;
      }
   };
}
function bitmapShadows()
{
   shadows.blendMode = shadowsVector.blendMode;
   shadows._alpha = shadowsVector._alpha;
   _root.makeBitmap(shadowsVector, this, shadows, shadowsVector._width + 100, shadowsVector._height + 100, true, 16777215);
}
function initBlocks()
{
   var _loc2_ = 0;
   var _loc3_ = this["block" + _loc2_];
   for(var _loc4_ = this["rope" + _loc2_]; _loc4_ != null; _loc4_ = this["rope" + _loc2_])
   {
      _loc4_.init(_loc3_);
      if(_loc2_ == 0)
      {
         _loc3_.init(this["blockPlat" + _loc2_], this["blockWall" + _loc2_]);
      }
      else
      {
         _loc3_.init(this["blockPlat" + _loc2_], _loc4_);
      }
      _loc2_++;
      _loc3_ = this["block" + _loc2_];
   }
}
baseGround = 1440;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Fortress Level 3";
roomNo = 457;
numSceneChars = 5;
_root.makeBackground();
_root.makeForeground();
bitmapShadows();
block0.createEmptyMovieClip("blockBitmap", 1);
block0.blockBitmap._x = block0.blockVector._x;
block0.blockBitmap._y = block0.blockVector._y;
_root.makeBitmap(block0.blockVector, block0, block0.blockBitmap, block0.blockVector._width, block0.blockVector._height, true, 16777215);
_root.loadSceneChars(numSceneChars);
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
