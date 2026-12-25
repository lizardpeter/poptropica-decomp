function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(numChars);
}
function init()
{
   var _loc4_ = undefined;
   for(var _loc3_ = 1; _loc3_ <= numChars; _loc3_++)
   {
      _loc4_ = this["char" + _loc3_];
      sharedContent.makeZombie(_loc4_);
   }
   leftExit.desc = ["Subway", 2696, 700];
   leftExit.labelText = "GO LEFT";
   leftExit.angle = 0;
   rightExit.desc = ["SubwayFinancial", 28, 494];
   rightExit.labelText = "GO RIGHT";
   rightExit.angle = 0;
   rightExit.scale = -100;
   if(char.avatar.checkItem(lightBulbNum) || char.avatar.checkEvent("zombie_usedLightBulb"))
   {
      bulb._visible = false;
   }
   else
   {
      bulb.onRollOver = _root.useArrow;
      bulb.item = lightBulbNum;
      bulb.id = "hit";
      bulb.funcName = "itemHit";
      bulb.hit = bulb;
      bulb.onRelease = doClick;
   }
   if(char.avatar.checkEvent("zombie_unlockedBunker") == true)
   {
      bunkerExit.desc = ["RomerosBunker", 2012, 455];
      bunkerExit.labelText = "ENTER";
      bunkerExit.angle = 360;
      bunkerExit.onRelease = doClick;
      bunkerExit.targetFunction = openBunker;
   }
   else
   {
      bunkerExit.onRelease = doClick;
      bunkerExit.onRollOver = _root.useArrow;
      bunkerExit.targetFunction = bunkerLocked;
   }
   trainExit0.desc = ["SubwayInterior", 515, 125];
   trainExit0.labelText = "GO DOWN";
   trainExit0.angle = -90;
   train.init([trainPlat0, trainPlat1, trainExit0], findTrainLights());
   if(char.avatar.checkEvent("zombie_rodeTrain") != true)
   {
      train.doHide();
   }
   else
   {
   }
   if(char.avatar.FunBrain_so.data.zombieTrainLights != true)
   {
      darkOverlay.trainLight._visible = false;
   }
   else if(train._visible == true)
   {
      sharedContent.addZombieLight(darkOverlay.trainLight);
   }
   _root.convertToBitmap(track);
}
function init2()
{
   this.onEnterFrame = waitPlat;
}
function bunkerLocked()
{
   _root.manualSay(char, "It's locked.");
}
function doClick()
{
   char.clickClipTarget(this);
}
function openBunker()
{
   if(char.avatar.checkEvent("zombie_openedBunker") == true)
   {
      char.exitRoom(this);
   }
   else
   {
      _root.takeClick._visible = true;
      _root.manualSay(char, "Looks like that\ncomputer program did\nthe trick.");
      char.sayFunction = sayUnlocked;
   }
}
function sayUnlocked()
{
   _root.manualSay(char, "The door is now unlocked!");
   char.sayFunction = function()
   {
      doorStand.targetFunction = atDoorStand;
      this.clickClipTarget(doorStand);
   };
   char1._x = char1.targetX = 670;
   char1._y = char1.ground = char1.targetY = char2.targetY = char2.ground = char2._y = bunkerPlat._y;
   char2._x = char2.targetX = char1._x - 50;
   char1.Static = char2.Static = true;
}
function atDoorStand()
{
   char.sayFunction = mx.utils.Delegate.create(_root.camera.scene, enterZombies);
   _root.manualSay(char, "What was that noise?");
}
function enterZombies()
{
   timer = 0;
   char1.targetX = char1._x + 300;
   char2.targetX = char2._x + 300;
   this.onEnterFrame = quickWait;
}
function quickWait()
{
   if(timer++ > 20)
   {
      delete this.onEnterFrame;
      char.sayFunction = mx.utils.Delegate.create(this, runDoor);
      _root.manualSay(char, "Ahhhh!");
   }
}
function runDoor()
{
   char1.targetX = char._x;
   char2.targetX = char._x - 50;
   char.clickClipTarget(bunkerExit);
   bunkerExit.targetFunction = function()
   {
      char.exitRoom(this);
   };
}
function findTrainLights()
{
   var _loc3_ = [darkOverlay.trainLight];
   var _loc2_ = 0;
   for(var _loc1_ = darkOverlay["trainLight" + _loc2_]; _loc1_ != null; _loc1_ = darkOverlay["trainLight" + _loc2_])
   {
      _loc3_.push(_loc1_);
      _loc2_++;
   }
   return _loc3_;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   var _loc4_ = undefined;
   for(var _loc3_ = 1; _loc3_ <= numChars; _loc3_++)
   {
      _loc4_ = this["char" + _loc3_];
      _loc4_.createNPC(300, 300, 0, 0, "random", undefined, "both");
      _loc4_.avatar.nextFrame();
   }
   _root.nextFrame();
}
baseGround = 1155;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Subway Bunker";
roomNo = 752;
notebookNum = 706;
pamphletNum = 707;
mapNum = 708;
flashlightNum = 709;
carKeysNum = 710;
subwayPassNum = 711;
energyBoostNum = 712;
boltCuttersNum = 713;
lightBulbNum = 714;
cameraNum = 715;
keycardNum = 716;
cellPhoneNum = 717;
coffeeNum = 718;
blueberriesNum = 719;
medallionNum = 1000;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
var numChars = 2;
var bunkerPlat;
var timer;
