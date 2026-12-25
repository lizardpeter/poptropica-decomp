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
   sharedContent.addOilSpill(702, 193, 80, 9);
   sharedContent.addOilSpill(4374, 305, 80, 10);
   ballroomExit.desc = ["BallroomS6", 260, 265];
   ballroomExit.labelText = "ENTER";
   ballroomExit.angle = 360;
   galleyExit.desc = ["GalleyS6", 3990, 547];
   galleyExit.labelText = "ENTER";
   galleyExit.angle = 360;
   ballroomExit.onPress = function()
   {
      char.avatar.FunBrain_so.data.s6oxygen = _root.oxygenBar.oxygenLevel;
      this.onEnterFrame = function()
      {
         if(char._y < this._y + 100)
         {
            delete this.onEnterFrame;
            char.loadScene("BallroomS6", 260, 265);
         }
      };
   };
   galleyExit.onPress = function()
   {
      char.avatar.FunBrain_so.data.s6oxygen = _root.oxygenBar.oxygenLevel;
      this.onEnterFrame = function()
      {
         if(char._y < this._y + 100)
         {
            delete this.onEnterFrame;
            char.loadScene("GalleyS6", 3990, 547);
         }
      };
   };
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
roomName = "Hallway S6";
roomNo = 578;
var isOilGame = true;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
