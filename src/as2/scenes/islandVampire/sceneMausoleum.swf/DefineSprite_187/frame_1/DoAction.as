function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVampire/assets/sharedContent.swf");
}
function loadDay2Content()
{
   createEmptyMovieClip("day2content", fg.getDepth() - 1);
   day2content.loadMovie("scenes/islandVampire/assets/day2Content.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   rightExit.desc = ["CastleGrounds", 1105, 1601];
   rightExit.labelText = "EXIT";
   rightExit.scale = -100;
   rightExit.angle = 0;
   if(char.avatar.checkItem(crowbarNum) == true)
   {
      crowbar._visible = false;
   }
   else
   {
      crowbar.onRollOver = _root.useArrow;
      crowbar.item = crowbarNum;
      crowbar.id = "hit";
      crowbar.funcName = "itemHit";
      crowbar.hit = crowbar;
      crowbar.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   if(char.avatar.checkItem(vampireNovelNum) == true)
   {
      vampireNovel._visible = false;
   }
   else
   {
      vampireNovel.onRollOver = _root.useArrow;
      vampireNovel.item = vampireNovelNum;
      vampireNovel.id = "hit";
      vampireNovel.funcName = "itemHit";
      vampireNovel.hit = vampireNovel;
      vampireNovel.onRelease = function()
      {
         char.clickClipTarget(this);
      };
   }
   if(char.avatar.checkEvent("vampire_day2Start") && !char.avatar.checkEvent("vampire_day2Complete"))
   {
      day2content.CharIntoBat();
      rightExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
   }
}
function init2()
{
}
baseGround = 471;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Mausoleum";
roomNo = 608;
var doRandomLightning = false;
vampireNovelNum = 410;
crowbarNum = 411;
glassEyeNum = 412;
armoryKeyNum = 413;
crossbowNum = 414;
notebookNum = 415;
garlicNum = 416;
wolfsbaneNum = 417;
mandrakeNum = 418;
amuletNum = 419;
logNum = 420;
rootBookNum = 421;
syringeNum = 422;
cageKeyNum = 423;
bucketNum = 424;
medalNum = 1025;
loadSharedContent();
loadDay2Content();
_root.makeBackground();
_root.loadSceneChars(0);
