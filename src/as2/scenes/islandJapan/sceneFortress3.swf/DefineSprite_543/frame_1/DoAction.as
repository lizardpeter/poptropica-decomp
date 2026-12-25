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
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 0, "casual", "HunterGiveUp", 1, "MTHsamurai01", 1, "MTHsamurai01", "MTHsamurai01", 1, "naginata", 1, "MTHsamurai01");
   char3.avatar.nextFrame();
   char4.createNPC(0, 200, 0, 0, "specific", 1, null, 13806194, 0, "open", "HunterGiveUp", 1, "MTHsamurai02", 1, "MTHsamurai01", "MTHsamurai01", 1, "samuraiSpear", 1, "MTHsamurai01");
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 0, "casual", "HunterGiveUp", 1, "MTHsamurai01", 1, "MTHsamurai01", "MTHsamurai01", 1, "naginata", 1, "MTHsamurai01");
   char5.avatar.nextFrame();
   char5._xscale *= -1;
   loadSharedContent();
}
function init()
{
   sharedContent.initEnemyAI();
   if(char.avatar.checkEvent("japan_startedLevel5"))
   {
      doorKey._visible = false;
      doorLock._visible = false;
   }
   else
   {
      sharedContent.initDoorKey();
   }
   for(i = 0; i <= 3; i++)
   {
      candle = this["candle" + i];
      viewArea = this["viewArea" + i];
      sharedContent.setLight(candle, viewArea);
   }
   if(char.avatar.checkEvent("japan_gotHaiku2"))
   {
      Haiku2._visible = false;
      delete Haiku2.onEnterFrame;
   }
   if(!char.avatar.checkEvent("japan_startedLevel4"))
   {
      setShadowTraining();
      char.avatar.completeEvent("japan_startedLevel4");
   }
}
function init2()
{
   shooter0.init(-1, 400);
   shooter1.init(1, 600);
}
function bitmapShadows()
{
   shadows.blendMode = shadowsVector.blendMode;
   shadows._alpha = shadowsVector._alpha;
   _root.makeBitmap(shadowsVector, this, shadows, shadowsVector._width + 100, shadowsVector._height + 100, true, 16777215);
   shadowsVector._visible = false;
}
function setShadowTraining()
{
   shadowTrainingHit.onEnterFrame = function()
   {
      if(this.hitTest(char.hit))
      {
         delete this.onEnterFrame;
         _root.ninjaTrainingText = "Keep in the shadows to remain unseen. Remember that throwing stars can take out unwanted light sources.";
         _root.popup("Japan/training.swf", true, false, true);
      }
   };
}
baseGround = 1880;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Fortress Level 2";
roomNo = 456;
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
numSceneChars = 5;
_root.makeBackground();
bitmapShadows();
_root.loadSceneChars(numSceneChars);
