function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandJapan/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 300, 0, 0, "specific", 1, null, 13806194, 0, "casual", "HunterGiveUp", 1, "MTHsamurai01", 1, "MTHsamurai01", "MTHsamurai01", 1, "naginata", 1, "MTHsamurai01");
   char1.avatar.nextFrame();
   char2.createNPC(200, 200, 0, 0, "specific", 1, null, 13806194, 0, "open", "HunterGiveUp", 1, "MTHsamurai02", 1, "MTHsamurai01", "MTHsamurai01", 1, "samuraiSpear", 1, "MTHsamurai01");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, null, 13806194, 0, "open", "HunterGiveUp", 1, "MTHsamurai02", 1, "MTHsamurai01", "MTHsamurai01", 1, "samuraiSpear", 1, "MTHsamurai01");
   char3.avatar.nextFrame();
   char3._xscale *= -1;
   char4.createNPC(200, 200, 0, 0, "specific", 1, null, 13806194, 0, "casual", "HunterGiveUp", 1, "MTHsamurai01", 1, "MTHsamurai01", "MTHsamurai01", 1, "naginata", 1, "MTHsamurai01");
   char4.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   sharedContent.initEnemyAI();
   if(char.avatar.checkEvent("japan_startedLevel4"))
   {
      doorKey._visible = false;
      doorLock._visible = false;
   }
   else
   {
      sharedContent.initDoorKey();
   }
   setTiltingWall();
   initBlocks();
   if(char.avatar.checkEvent("japan_gotHaiku1"))
   {
      Haiku1._visible = false;
      delete Haiku1.onEnterFrame;
   }
   char.avatar.completeEvent("japan_startedLevel3");
}
function init2()
{
}
function initBlocks()
{
   var _loc2_ = 0;
   var _loc3_ = this["block" + _loc2_];
   for(var _loc4_ = this["rope" + _loc2_]; _loc4_ != null; _loc4_ = this["rope" + _loc2_])
   {
      _loc4_.init(_loc3_);
      _loc3_.init(this["blockHit" + _loc2_], this["blockWall" + _loc2_]);
      _loc2_++;
      _loc3_ = this["block" + _loc2_];
   }
}
function setTiltingWall()
{
   tiltingRope.starHit = true;
   tiltingRope.starHitFunction = function()
   {
      this._visible = false;
      this.starHit = false;
      tiltingWallHit.id = null;
      tiltingWall.maxR = -90;
   };
   tiltingWall.startR = tiltingWall.maxR = tiltingWall._rotation;
   tiltingWall.accelR = -0.5;
   tiltingWall.velR = 0;
   tiltingWall.onEnterFrame = function()
   {
      if(this._rotation > this.maxR)
      {
         this.velR += this.accelR;
         this._rotation += this.velR;
      }
      else
      {
         this.velR = 0;
         this._rotation = this.maxR;
      }
      if(this.maxR == -90)
      {
      }
      else if(char.currentWallHit == tiltingWallHit)
      {
         if(this.maxR < 0)
         {
            this.maxR += 1;
         }
      }
      else
      {
         this.maxR = this.startR;
      }
      tiltingRope._rotation = -this._rotation * 3 - 10;
   };
}
baseGround = 1448;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Fortress Level 1";
roomNo = 455;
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
numSceneChars = 4;
_root.makeBackground();
block0.createEmptyMovieClip("blockBitmap", 1);
block0.blockBitmap._x = block0.blockVector._x;
block0.blockBitmap._y = block0.blockVector._y;
_root.makeBitmap(block0.blockVector, block0, block0.blockBitmap, block0.blockVector._width, block0.blockVector._height, true, 16777215);
_root.loadSceneChars(numSceneChars);
