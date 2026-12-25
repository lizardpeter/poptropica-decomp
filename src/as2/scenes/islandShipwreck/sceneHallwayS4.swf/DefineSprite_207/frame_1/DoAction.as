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
   sharedContent.makeWater(1639);
   sharedContent.addOxygenStream(221, 1935, -2, -4);
   sharedContent.addOxygenStream(173, 2943, 5, -4);
   sharedContent.addOxygenStream(382, 3362, -2, -4);
   sharedContent.addOxygenStream(280, 4172, 3, -4);
   bigBox.platform = boxPlat;
   bigBox.buoyancy = -20;
   smallBox.buoyancy = -10;
   sharedContent.addFloat(bigBox, true);
   sharedContent.addFloat(smallBox, true);
   ballroomExit.desc = ["BallroomS4", 986, 511];
   ballroomExit.labelText = "ENTER";
   ballroomExit.angle = 360;
   galleyExit.desc = ["GalleyS4", 329, 356];
   galleyExit.labelText = "ENTER";
   galleyExit.angle = 360;
}
function init2()
{
}
baseGround = 4324;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hallway Stage 4";
roomNo = 578;
medalNum = 1024;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
