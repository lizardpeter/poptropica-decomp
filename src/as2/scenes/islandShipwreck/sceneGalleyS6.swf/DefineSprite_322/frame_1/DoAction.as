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
   sharedContent.addOilSpill(1496, 158, 60, 4);
   sharedContent.addOilSpill(2002, 913, 60, 5);
   sharedContent.addOilSpill(1191, 902, 60, 6);
   hallwayExit.desc = ["HallwayS6", 4035, 331];
   hallwayExit.labelText = "ENTER";
   hallwayExit.angle = 360;
   bridgeExit.desc = ["BridgeS6", 1580, 134];
   bridgeExit.labelText = "ENTER";
   hallwayExit.onPress = function()
   {
      char.avatar.FunBrain_so.data.s6oxygen = _root.oxygenBar.oxygenLevel;
      this.onEnterFrame = function()
      {
         if(char._y < this._y + 100)
         {
            delete this.onEnterFrame;
            char.loadScene("HallwayS6", 4035, 331);
         }
      };
   };
   bridgeExit.onPress = function()
   {
      char.avatar.FunBrain_so.data.s6oxygen = _root.oxygenBar.oxygenLevel;
      this.onEnterFrame = function()
      {
         if(char._y < this._y + 100)
         {
            delete this.onEnterFrame;
            char.loadScene("BridgeS6", 1580, 134);
         }
      };
   };
}
function init2()
{
}
baseGround = 958;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Galley S6";
roomNo = 581;
var isOilGame = true;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
