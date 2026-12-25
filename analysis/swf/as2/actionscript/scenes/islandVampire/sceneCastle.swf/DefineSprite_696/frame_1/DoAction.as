function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVampire/assets/sharedContent.swf");
}
function loadDay2Content()
{
   createEmptyMovieClip("day2content",fg.getDepth() - 1);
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
   groundsExit.desc = ["CastleGrounds",3541,1350];
   groundsExit.labelText = "ENTER";
   groundsExit.angle = 360;
   labExit.desc = ["Laboratory",637,587];
   labExit.labelText = "ENTER";
   labExit.angle = 0;
   labWindowExit.desc = ["Laboratory",77,469];
   labWindowExit.labelText = "ENTER";
   labWindowExit.angle = 360;
   countsChamberExit.desc = ["CountsChamber",155,990];
   countsChamberExit.labelText = "ENTER";
   countsChamberExit.scale = -100;
   countsChamberExit.angle = 0;
   greenhouseExit.desc = ["Armory",400,600];
   greenhouseExit.labelText = "ENTER";
   greenhouseExit.angle = 360;
   greatHallExit.desc = ["GreatHall",1146,953];
   greatHallExit.labelText = "ENTER";
   greatHallExit.angle = 360;
   if(char.avatar.checkEvent("vampire_openedGreatHall") != true)
   {
      openedHall = false;
      knockerClick.onPress = clickItem;
      knockerClick.onRollOver = _root.useArrow;
      knockerClick.targetFunction = doKnocker;
      bgVector.openDoor._visible = false;
   }
   else
   {
      openedHall = true;
      knockerClick.desc = ["GreatHall",2498,1676];
      knockerClick.labelText = "ENTER";
      knockerClick.angle = 360;
      _root.setExitClick(knockerClick);
      wall0.id = wall1.id = null;
   }
   initBoulders();
   _root.makeBackground();
   if(char.avatar.checkEvent("vampire_day2Start") && !char.avatar.checkEvent("vampire_day2Complete"))
   {
      day2content.CharIntoBat();
      labWindowExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      labExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      countsChamberExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      greatHallExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      knockerClick.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      groundsExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      day2content.LoadHunterNPC(greatHallExit._x,greatHallExit._y);
   }
}
function init2()
{
   wall0.noArrows = wall1.noArrows = true;
   fountHit0.fountain = fount0;
   fountHit1.fountain = fount1;
   fountHit2.fountain = fount2;
   fountHit3.fountain = fount3;
   fountHit0.gridFunc = fountHit1.gridFunc = fountHit2.gridFunc = fountHit3.gridFunc = blockFount;
   initVine();
}
function blockFount(b)
{
   var _loc3_ = b._x - this._x;
   if(Math.abs(_loc3_) > Math.abs(b.vx))
   {
      return undefined;
   }
   if(Math.sqrt(b.vx * b.vx + b.vy * b.vy) > 20)
   {
      return undefined;
   }
   delete this.gridFunc;
   hitGrid.removeBoulder(b);
   b._x = this._x;
   b._y = this._y - b.radius;
   delete b.onPress;
   delete b.onRollOver;
   this.fountain.doBlock();
   if(--freeCount == 0)
   {
      char.avatar.completeEvent("vampire_blockedFountains");
   }
}
function doKnocker()
{
   _root.manualSay(char,"It\'s locked up tight.");
}
function clickItem()
{
   char.clickClipTarget(this);
}
function initVine()
{
   if(char.avatar.checkEvent("vampire_vineGrew") == true)
   {
      vine.gotoAndStop(vine._totalframes);
      _root.convertToBitmap(vine);
   }
   else if(char.avatar.checkEvent("vampire_growVine") == true)
   {
      _root.takeClick._visible = true;
      panChar = vineStartPlat;
      this.savedPanMax = _root.panMax;
      _root.panMax = 20;
      this.onEnterFrame = waitVine;
   }
   else
   {
      disableVinePlats();
      labExit._visible = labWindowExit._visible = countsChamberExit._visible = greenhouseExit._visible = false;
   }
}
function waitVine()
{
   var _loc4_;
   var _loc3_;
   if(panChar == vineStartPlat)
   {
      _loc4_ = 320 - (_root.camera._x + panChar._x);
      _loc3_ = 240 - (_root.camera._y + panChar._y);
      if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < 100)
      {
         panChar = vinePlat0;
         vine.play();
      }
   }
   if(vine._currentframe < vine._totalframes)
   {
      return undefined;
   }
   char.avatar.completeEvent("vampire_vineGrew");
   _root.convertToBitmap(vine);
   delete this.onEnterFrame;
   _root.takeClick._visible = false;
   panChar = char;
   _root.panMax = this.savedPanMax;
   delete this.savedPanMax;
   enableVinePlats();
}
function disableVinePlats()
{
   var _loc2_ = 0;
   var _loc3_ = this.vinePlat0;
   do
   {
      _loc3_.id = null;
      _loc2_ = _loc2_ + 1;
      _loc3_ = this["vinePlat" + _loc2_];
   }
   while(_loc3_ != null);
   _loc2_ = 0;
   while(_loc2_ <= 7)
   {
      this["hiddenPlatform" + _loc2_].id = null;
      _loc2_ = _loc2_ + 1;
   }
}
function enableVinePlats()
{
   var _loc3_ = 0;
   var _loc2_ = this.vinePlat0;
   do
   {
      _loc2_.id = "hit";
      _loc3_ = _loc3_ + 1;
      _loc2_ = this["vinePlat" + _loc3_];
   }
   while(_loc2_ != null);
}
function useBucket()
{
   var _loc4_ = fount1._x - char._x;
   var _loc3_ = fount1._y - char._y;
   if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) > 1000)
   {
      _root.manualSay("I don\'t see any water\nto fill it with.");
      return undefined;
   }
   char.clickClipTarget(fount1);
   this.onEnterFrame = waitBucket;
}
function waitBucket()
{
   var _loc4_ = fount1._x - char._x;
   if(Math.abs(_loc4_) > fount1._width)
   {
      return undefined;
   }
   var _loc3_ = fount1._y - char._y;
   if(_loc3_ > fount1._height)
   {
      return undefined;
   }
   char.targetClip = null;
   char.trackingClip = false;
   this.useTargetControl = false;
   delete this.onEnterFrame;
   char.avatar.completeEvent("vampire_filledBucket");
   _root.pickedItem = bucketNum;
   _root.popup("getcard.swf");
}
function boulderStuck()
{
   _root.manualSay(char,"It\'s stuck. I need something\nto pry it loose.");
}
function useCrowbar()
{
   var _loc3_;
   var _loc2_;
   if(openedHall != true)
   {
      _loc3_ = knockerClick._x - char._x;
      _loc2_ = knockerClick._y - 50 - char._y;
      if(Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_) < 240)
      {
         _root.manualSay(char,"That won\'t help. It\'s locked\nfrom the other side.");
         return undefined;
      }
   }
   _loc3_ = crowbarPlatform._x - char._x;
   _loc2_ = crowbarPlatform._y - char._y;
   if(blockedFountains == true || Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_) > 400)
   {
      _root.manualSay(char,"I don\'t see anything I can\nuse it on.");
      return undefined;
   }
   crowbarPlatform.targetFunction = freeBoulder;
   char.clickClipTarget(crowbarPlatform);
}
function openSewer()
{
   boulderClick._visible = false;
   delete boulderClick.onPress;
   delete boulderClick.onRollOver;
   hitGrid.addBoulder(boulder0);
   boulder0.swapDepths(knockerClick);
}
function freeBoulder()
{
   char._xscale = char.charScale;
   char.action("crowbar");
}
function initBoulders()
{
   hitGrid.init();
   hitGrid.addBoulder(boulder1);
   hitGrid.addBoulder(boulder2);
   if(char.avatar.checkEvent("vampire_blockedFountains") == true)
   {
      hitGrid.addBoulder(boulder0);
      boulder0.swapDepths(knockerClick);
      boulderClick._visible = false;
      boulder0._x = fountHit0._x;
      boulder0._y = fountHit0._y - boulder0.radius;
      boulder1._x = fountHit3._x;
      boulder1._y = fountHit3._y - boulder0.radius;
      boulder2._x = fountHit2._x;
      boulder2._y = fountHit2._y - boulder0.radius;
      freeCount = 0;
   }
   else
   {
      freeCount = 3;
      boulderClick.onPress = clickItem;
      boulderClick.onRollOver = _root.useArrow;
      boulderClick.targetFunction = boulderStuck;
   }
}
baseGround = 2950;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Castle";
roomNo = 609;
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
_root.makeBackdrop();
_root.loadSceneChars(0);
var freeCount;
var openedHall;
