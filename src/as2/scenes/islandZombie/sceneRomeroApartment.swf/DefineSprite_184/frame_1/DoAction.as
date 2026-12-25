function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(0);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100, 200, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(!char.avatar.checkEvent("zombie_gotRomeroPass"))
   {
      item1.onRollOver = _root.useArrow;
      item1.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      item1.targetFunction = function()
      {
         _root.avatar.FunBrain_so.data.zombieClueFrame = 2;
         char.avatar.completeEvent("zombie_gotRomeroPass");
         _root.pickedItem = notebookNum;
         _root.popup("getcard.swf");
         item1._visible = false;
         enableGame();
      };
   }
   else
   {
      item1._visible = false;
      enableGame();
   }
   hitbtn1.onRollOver = _root.useArrow;
   hitbtn1.onRelease = function()
   {
      char.clickClipTarget(this);
      this.targetFunction = function()
      {
         _root.manualSay(char, "Looks like somebody was\ndissecting this poor melon.");
      };
   };
   hitbtn2.onRollOver = _root.useArrow;
   hitbtn2.onRelease = function()
   {
      char.clickClipTarget(this);
      this.targetFunction = function()
      {
         _root.manualSay(char, "Whoever lived here had\na freaky fruit fixation.");
      };
   };
   hitbtn3.onRollOver = _root.useArrow;
   hitbtn3.onRelease = function()
   {
      char.clickClipTarget(this);
      this.targetFunction = function()
      {
         _root.manualSay(char, "No time for jelly,\nbecause I'm in a jam!");
      };
   };
}
function init2()
{
}
baseGround = 540;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Romero Apartment";
roomNo = 745;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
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
