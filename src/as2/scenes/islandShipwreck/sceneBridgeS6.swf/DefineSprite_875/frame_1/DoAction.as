function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   char.avatar.hand1._x = -50;
   char.avatar.hand1._y = 20;
   sharedContent.makeWater(0, water, "0x46411B");
   sharedContent.addOilSpill(1290, 812, 100, 7);
   sharedContent.addOilSpill(54, 195, 80, 8);
   rightExit.onPress = function()
   {
      char.avatar.FunBrain_so.data.s6oxygen = _root.oxygenBar.oxygenLevel;
   };
}
function init2()
{
}
baseGround = 940;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Bridge S6";
roomNo = 577;
var isOilGame = true;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
