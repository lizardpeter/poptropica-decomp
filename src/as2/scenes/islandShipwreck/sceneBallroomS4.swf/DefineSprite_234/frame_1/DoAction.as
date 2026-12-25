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
   sharedContent.makeWater(0, water);
   sharedContent.addOxygenStream(290, 119, 2, 0);
   sharedContent.addOxygenStream(389, 119, -2, 0);
   sharedContent.addOxygenStream(354, 455, 0, -5);
   sharedContent.addOxygenStream(463, 258, 0, 1);
   sharedContent.addOxygenStream(554, 324, 0, 1);
   sharedContent.addOxygenStream(583, 286, -2, 0);
   topExit.onPress = function()
   {
      this.onEnterFrame = function()
      {
         if(char._y < 170)
         {
            delete this.onEnterFrame;
            char.loadScene("EngineRoomS4", 424, 2050, "Shipwreck");
         }
      };
   };
}
function init2()
{
}
baseGround = 600;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "BallroomS4";
roomNo = 579;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
