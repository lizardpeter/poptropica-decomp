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
   sharedContent.makeWater(-10);
   sharedContent.addOxygenStream(2663, 228, -4, -8);
   sharedContent.addOxygenStream(4461, 314, -12, 2);
   sharedContent.addOxygenStream(1204, 475, 2, -8);
   ballroomExit.desc = ["BallroomS5", 259, 251];
   ballroomExit.labelText = "ENTER";
   ballroomExit.angle = 360;
   galleyExit.desc = ["GalleyS5", 4306, 417];
   galleyExit.labelText = "ENTER";
   galleyExit.angle = 360;
}
function init2()
{
}
baseGround = 666;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hallway Stage 5";
roomNo = 578;
medalNum = 1024;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
