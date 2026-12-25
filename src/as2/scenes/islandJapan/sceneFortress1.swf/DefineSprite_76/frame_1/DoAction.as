function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 100, 0, 0, "specific", 1, "undefined", 13806194, 0, "casual", "HunterGiveUp", 1, "MTHsamurai01", 1, "MTHsamurai01", "MTHsamurai01", 1, "naginata", 1, "MTHsamurai01");
   char1.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   sharedContent.initEnemyAI();
   if(!char.avatar.checkEvent("japan_startedLevel2"))
   {
      setVisionTraining();
      char.avatar.completeEvent("japan_startedLevel2");
   }
}
function init2()
{
}
function setVisionTraining()
{
   visionTrainingHit.onEnterFrame = function()
   {
      if(this.hitTest(char.hit))
      {
         delete this.onEnterFrame;
         _root.ninjaTrainingText = "Use ninja vision from the ninja menu to scope out your surroundings and locate enemies.";
         _root.popup("Japan/training.swf", true, false, true);
      }
   };
}
baseGround = 1130;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Fortress Rooftops";
roomNo = 454;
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
numSceneChars = 1;
_root.makeBackdrop();
_root.makeBackground();
_root.loadSceneChars(numSceneChars);
