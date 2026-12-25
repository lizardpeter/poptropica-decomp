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
   sharedContent.addOilSpill(1078, 386, 75, 2);
   sharedContent.addOilSpill(1842, 306, 70, 3);
   topExit.onPress = function()
   {
      char.avatar.FunBrain_so.data.s6oxygen = _root.oxygenBar.oxygenLevel;
      this.onEnterFrame = function()
      {
         if(char._y < 400)
         {
            delete this.onEnterFrame;
            char.loadScene("HallwayS6", 1614, 270, "Shipwreck");
         }
      };
   };
   rightExit.onPress = function()
   {
      char.avatar.FunBrain_so.data.s6oxygen = _root.oxygenBar.oxygenLevel;
   };
}
function init2()
{
}
function getRandom(min, max)
{
   randno = Math.ceil(Math.random() * (max - min)) + min;
   return randno;
}
baseGround = 1203;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Ballroom S6";
roomNo = 579;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
var isOilGame = true;
_root.loadSceneChars(0);
