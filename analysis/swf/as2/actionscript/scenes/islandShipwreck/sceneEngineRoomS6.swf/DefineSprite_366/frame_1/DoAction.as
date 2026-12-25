function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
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
   cuda1._visible = false;
   cuda2._visible = false;
   sharedContent.makeWater(0,water,"0x46411B");
   sharedContent.addOilSpill(497,953,85,0);
   sharedContent.addOilSpill(1459,1126,60,1);
   if(!char.avatar.checkEvent("shipwreck_sawS6Intro"))
   {
      this.onEnterFrame = function()
      {
         var _loc3_;
         if(char._x < 1663 && char._y > 1114 && (char._x > 1246 && char._y > 1141))
         {
            _loc3_ = 0;
            _root.takeClick._visible = true;
            _root.manualSay(char,"There\'s a leak.\nTime to see if this\ngear works!");
            char.sayFunction = function()
            {
               _root.takeClick._visible = false;
               char.avatar.completeEvent("shipwreck_sawS6Intro");
            };
            delete this.onEnterFrame;
         }
      };
   }
   leftExit.onPress = function()
   {
      char.avatar.FunBrain_so.data.s6oxygen = _root.oxygenBar.oxygenLevel;
   };
   rightExit.onPress = function()
   {
      char.avatar.FunBrain_so.data.s6oxygen = 100;
   };
}
function init2()
{
}
baseGround = 1355;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Engine Room S6";
roomNo = 580;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
var maxSpeed = 15;
var isOilGame = true;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
