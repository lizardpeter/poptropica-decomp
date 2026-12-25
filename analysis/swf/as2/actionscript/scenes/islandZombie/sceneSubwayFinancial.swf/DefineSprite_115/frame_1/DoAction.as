function initTrainData()
{
   var _loc3_ = char.avatar.FunBrain_so;
   var _loc2_ = _loc3_.userData;
   if(_loc2_.trainLoc == null)
   {
      _loc2_.trainLoc = trainLoc = "Subway";
   }
   else
   {
      trainLoc = _loc2_.trainLoc;
   }
   if(train != null && trainLoc != _root.desc)
   {
      train.doHide();
   }
}
function setTrainLoc(sceneName)
{
   trainLoc = uData.trainLoc = sceneName;
   char.avatar.FunBrain_so.flush();
}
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
   var _loc3_ = 1;
   while(_loc3_ <= numChars)
   {
      charZombie = this["char" + _loc3_];
      sharedContent.makeZombie(charZombie);
      _loc3_ = _loc3_ + 1;
   }
   financeExit.desc = ["Financial",2000,2440];
   financeExit.labelText = "ENTER";
   financeExit.angle = 360;
   leftExit.desc = ["SubwayBunker",1653,1017];
   leftExit.labelText = "GO LEFT";
   leftExit.angle = 0;
   train.init([trainPlat0,trainPlat1,trainPlat2,trainExit0]);
   initTrainData();
   gate.init(gateWall,false);
   if(char.avatar.checkEvent("zombie_openedSubwayFinancial") != true)
   {
      passBox.onRollOver = _root.useArrow;
      passBox.onPress = doClick;
      passBox.targetFunction = atPassBox;
   }
   else
   {
      gate.setOpen(true);
   }
}
function init2()
{
   if(gate.isOpen() == false && char._x < gate._x)
   {
      this.onEnterFrame = waitSay;
   }
}
function doClick()
{
   if(gate.isOpen() == false && char._x < gate._x)
   {
      _root.manualSay(char,"I can\'t reach the scanner\nfrom this side.");
   }
   else
   {
      char.clickClipTarget(this);
   }
}
function waitSay()
{
   if(char.hitTest(gateWall) == true)
   {
      _root.manualSay(char,"I can\'t reach the scanner\nfrom this side.");
      delete this.onEnterFrame;
   }
}
function atPassBox()
{
   if(usedPass == true)
   {
      char.avatar.completeEvent("zombie_openedSubwayFinancial");
      gate.openGate();
   }
   else
   {
      _root.manualSay(char,"I can\'t get in\nwithout a subway pass.");
   }
}
function useSubwayPass()
{
   usedPass = true;
   char.clickClipTarget(passBox);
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
baseGround = 488;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Subway Financial";
roomNo = 752;
var trainLoc;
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
var numChars = 3;
var usedPass;
