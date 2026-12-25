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
   _root.convertToBitmap(sign);
   _root.convertToBitmap(fence);
   beamGame = new BeamGame(this);
   subwayExit.desc = ["SubwayFinancial", 1366, 226];
   subwayExit.labelText = "GO DOWN";
   subwayExit.angle = -90;
   rightExit.desc = ["ZombieTunnel", 50, 643];
   rightExit.labelText = "GO RIGHT";
   rightExit.angle = 0;
   rightExit.scale = -100;
   leftExit.desc = ["AdGroundH27", 738, 432];
   leftExit.labelText = "GO LEFT";
   leftExit.angle = 0;
   leftExit.leftExit = ["ShadySide", 3997, 1875];
   leftExit.rightExit = ["Financial", 36, 2456];
   shopExit.desc = ["SmoothieShop", 375, 540];
   shopExit.labelText = "ENTER";
   shopExit.angle = 360;
   var _loc4_ = undefined;
   for(var _loc3_ = 1; _loc3_ <= 2; _loc3_++)
   {
      _loc4_ = this["char" + _loc3_];
      sharedContent.makeZombie(_loc4_);
   }
   char1.checkHits = true;
   makeStopBtn();
   if(char.avatar.checkItem(medallionNum))
   {
      char3.interaction = "phrase";
      char3.talkyText = "I told my wife I didn't\nlike fruit. She still won't\nadmit she was wrong,\nthough.";
      char4.interaction = "phrase";
      char4.talkyText = "Being a zombie was pure\nagony, but it was kind of\nnice to get the time off\nwork.";
      char5.interaction = "phrase";
      char5.talkyText = "Thanks for your help solving\nthat whole zombie thing. I\nwould have helped, but,\nyou know... I was a zombie.";
   }
   else
   {
      char3._visible = char4._visible = char5._visible = false;
      delete char3.onEnterFrame;
      delete char4.onEnterFrame;
      delete char5.onEnterFrame;
   }
}
function init2()
{
   craneClick.onRollOver = _root.useArrow;
   craneClick.onPress = doClick;
   craneClick.targetFunction = startCrane;
   lunchPail.onRollOver = _root.useArrow;
   lunchPail.onPress = doClick;
   lunchPail.targetFunction = openPail;
   initDepths();
}
function doClick()
{
   char.clickClipTarget(this);
}
function startCrane()
{
   bgClick = bg.onPress;
   delete bg.onPress;
   char.targetX = char._x;
   char.targetY = char._y;
   char.airControl = false;
   char.mouseFollow = false;
   bgRoll = bg.onRollOver;
   bg.onRollOver = doArrow;
   _root.pointer.gotoAndStop("target");
   delete lunchPail.onPress;
   delete lunchPail.onRollOver;
   btnStop._visible = true;
   beamGame.doStart();
}
function doArrow()
{
   _root.pointer.gotoAndStop("arrow");
}
function stopCrane()
{
   lunchPail.onRollOver = _root.useArrow;
   lunchPail.onPress = doClick;
   _root.pointer.gotoAndStop("directional");
   bg.onPress = bgClick;
   bg.onRollOver = bgRoll;
   btnStop._visible = false;
   beamGame.doStop();
}
function initDepths()
{
   var _loc3_ = 0;
   for(var _loc2_ = this["anchor" + _loc3_]; _loc2_ != null; _loc2_ = this["anchor" + _loc3_])
   {
      _loc2_.swapDepths(this.getNextHighestDepth());
      _loc3_++;
   }
   char.swapDepths(this.getNextHighestDepth());
   darkOverlayCropped.swapDepths(this.getNextHighestDepth());
   fg.swapDepths(this.getNextHighestDepth());
}
function getSubwayPass()
{
   char.avatar.getItem(subwayPassNum);
   _root.pickedItem = subwayPassNum;
   _root.popup("getcard.swf");
}
function openPail()
{
   _root.popup("Zombie/lunchpail.swf", true, true, false);
}
function makeStopBtn()
{
   var _loc3_ = _root.createEmptyMovieClip("ZomCraneStop", _root.getNextHighestDepth());
   _loc3_._visible = false;
   ldr = new MovieClipLoader();
   ldr.addListener(this);
   ldr.loadClip("scenes/islandZombie/assets/btnStop.swf", _loc3_);
}
function onLoadInit(mc)
{
   ldr.removeListener(this);
   delete ldr;
   btnStop = mc.btnStop;
   btnStop.onRollOver = _root.useArrow;
   btnStop.onRelease = mx.utils.Delegate.create(this, stopCrane);
   btnStop._visible = false;
   mc._visible = true;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(300, 300, 0, 0, "specific", 1, 1, 13806194, 4470824, "casual", 99, "shadow2", 1, "tt_goon", 1, "conworker1", 1, 1, "wlconstr", "conworker1");
   char1.avatar.nextFrame();
   char2.createNPC(300, 300, 0, 0, "random", undefined, "both");
   char2.avatar.nextFrame();
   char3.createNPC(300, 300, 0, 0, "specific", 1, 1, 13806194, 4470824, "casual", 99, "shadow2", 1, "tt_goon", 1, "conworker1", 1, 1, "wlconstr", "conworker1");
   char3.avatar.nextFrame();
   char4.createNPC(300, 300, 0, 0, "random", undefined, "both");
   char4.avatar.nextFrame();
   char5.createNPC(300, 300, 0, 0, "random", undefined, "both");
   char5.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 2449;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Financial District";
roomNo = 740;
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
_root.makeForeground();
var numChars = 5;
var ldr;
var btnStop;
var crane;
var bgClick;
var bgRoll;
var beamGame;
