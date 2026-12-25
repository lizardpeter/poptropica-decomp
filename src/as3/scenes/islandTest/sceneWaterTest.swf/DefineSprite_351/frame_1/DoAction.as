function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16768401, 10066329, "squint", "rat", "shadow1", "oldPilot", "bald", "oldPilot", "oldPilot", 1, 1, "oldPilot", 1);
   char1.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   sharedContent.makeWater(650, water);
   sharedContent.addOxygenBubble(200, 800);
   sharedContent.addOxygenBubble(700, 1000);
   sharedContent.addOxygenStream(900, 1170, 5, 0);
   char1.followPlayer(char);
   someClip.onPress = function()
   {
      char.clickClipTarget(this);
   };
}
function init2()
{
}
function dropWaterLevel()
{
   onEnterFrame = function()
   {
      water.waterLevel++;
   };
}
baseGround = 1752;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Water Test";
roomNo = 0;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
