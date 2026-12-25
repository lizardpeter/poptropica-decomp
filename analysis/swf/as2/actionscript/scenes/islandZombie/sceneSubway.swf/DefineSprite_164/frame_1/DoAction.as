function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(numChars);
}
function init()
{
   var _loc4_;
   var _loc3_ = 1;
   while(_loc3_ <= numChars)
   {
      _loc4_ = this["char" + _loc3_];
      sharedContent.makeZombie(_loc4_);
      _loc3_ = _loc3_ + 1;
   }
   wharfExit.desc = ["SubwayWharf",1458,504];
   wharfExit.labelText = "GO LEFT";
   wharfExit.angle = 0;
   rightExit.desc = ["SubwayBunker",40,1155];
   rightExit.labelText = "GO RIGHT";
   rightExit.angle = 0;
   rightExit.scale = -100;
   train.init([trainPlat0,trainPlat1,trainExit0],findTrainLights());
   _root.convertToBitmap(frontTrack);
   if(char.avatar.checkEvent("zombie_unblockedTrain"))
   {
      rocks.rock1._x = -30;
      rocks.rock2._x = 30;
      train.setLoc(796);
   }
   else
   {
      rocks.onRollOver = _root.useArrow;
      rocks.onPress = doClick;
      rocks.targetFunction = moveRocks;
   }
   if(char.avatar.checkEvent("zombie_rodeTrain") == true)
   {
      train.doHide();
   }
   if(char.avatar.FunBrain_so.data.zombieTrainLights != true)
   {
      darkOverlay.trainLight._visible = false;
   }
   else if(train._visible == true)
   {
      sharedContent.addZombieLight(darkOverlay.trainLight);
   }
}
function init2()
{
   initTrainExit();
}
function doClick()
{
   char.clickClipTarget(this);
}
function initTrainExit()
{
   trainExit0.desc = ["SubwayInterior",516,69];
   trainExit0.labelText = "GO DOWN";
   trainExit0.angle = -90;
   delete trainExit0.onRelease;
   trainExit0.onRelease = mx.utils.Delegate.create(this,tryTrainExit);
}
function tryTrainExit()
{
   if(char._y > trainPlat1._y + 10)
   {
      _root.takeClick._visible = true;
      char.sayFunction = mx.utils.Delegate.create(this,doPan);
      _root.manualSay(char,"I\'ll need to find a way\nto get up there first.");
   }
   else
   {
      char.clickClipTarget(trainExit0);
   }
}
function doPan()
{
   delete char.sayFunction;
   if(this.panMgr == null)
   {
      this.panMgr = new PanMgr(this,panClip);
   }
   panMgr.autoPause = true;
   panMgr.autoRestore = true;
   panMgr.waitPan(panClip,70,null,0);
}
function findTrainLights()
{
   var _loc3_ = [darkOverlay.trainLight];
   var _loc2_ = 0;
   var _loc1_ = darkOverlay["trainLight" + _loc2_];
   while(_loc1_ != null)
   {
      _loc3_.push(_loc1_);
      _loc2_ = _loc2_ + 1;
      _loc1_ = darkOverlay["trainLight" + _loc2_];
   }
   return _loc3_;
}
function moveRocks()
{
   delete rocks.onRollOver;
   delete rocks.onPress;
   delete rocks.targetFunction;
   char.avatar.completeEvent("zombie_unblockedTrain");
   train.moveFunc = mx.utils.Delegate.create(this,moveDone);
   train.rollTo(796);
   var _loc2_ = rocks.rock1;
   _loc2_.vx = -10;
   _loc2_.radius = _loc2_._width / 2;
   _loc2_ = rocks.rock2;
   _loc2_.vx = 10;
   _loc2_.radius = _loc2_._width / 2;
   rocks.onEnterFrame = animRocks;
}
function animRocks()
{
   var _loc2_ = this.rock1;
   _loc2_._x += _loc2_.vx;
   _loc2_.vx *= 0.8;
   _loc2_._rotation += 57.29577951308232 * _loc2_.vx / _loc2_.radius;
   _loc2_ = this.rock2;
   _loc2_._x += _loc2_.vx;
   _loc2_.vx *= 0.8;
   _loc2_._rotation += 57.29577951308232 * _loc2_.vx / _loc2_.radius;
   if(Math.abs(_loc2_.vx) < 1)
   {
      delete this.onEnterFrame;
   }
}
function moveDone()
{
   delete train.moveFunc;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   var _loc3_ = 1;
   while(_loc3_ <= numChars)
   {
      charZombie = this["char" + _loc3_];
      charZombie.createNPC(300,300,0,0,"random",undefined,"both");
      charZombie.avatar.nextFrame();
      _loc3_ = _loc3_ + 1;
   }
   _root.nextFrame();
}
baseGround = 700;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Subway Main";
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
medicalGunNum = 720;
superAntidote = 721;
medallionNum = 1032;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
loadSharedContent();
_root.makeBackdrop();
_root.makeBackground();
var numChars = 3;
_root.panMax = 30;
