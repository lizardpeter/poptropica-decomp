function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandZombie/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   _root.loadSceneChars(3);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(200, 200, 0, 0, "random", undefined, both);
   char1.avatar.nextFrame();
   char2.createNPC(100, 100, 0, 0, "random", undefined, both);
   char2.avatar.nextFrame();
   char3.createNPC(100, 100, 0, 0, "random", undefined, both);
   char3.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("zombie_gotRomeroPass") && char.avatar.checkEvent("zombie_gotJoeDietPlan") && char.avatar.checkEvent("zombie_gotValleyRain"))
   {
      sharedContent.makeZombie(char1);
   }
   else
   {
      char1._visible = false;
   }
   sharedContent.makeZombie(char2);
   sharedContent.makeZombie(char3);
}
function init2()
{
}
baseGround = 1065;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Brownstone Interior";
roomNo = 744;
_root.makeBackdrop();
_root.makeBackground();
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
