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
   sharedContent.addOxygenBubble(2914, 197);
   sharedContent.addOxygenBubble(802, 332);
   sharedContent.addOxygenBubble(2806, 806);
   sharedContent.addOxygenStream(2262, 382, 2, 8);
   sharedContent.addOxygenStream(3880, 391, 3, -6);
   sharedContent.addOxygenStream(1815, 569, -6, 6);
   sharedContent.addOxygenStream(4322, 490, -3, -6);
   hallwayExit.desc = ["HallwayS5", 4035, 331];
   hallwayExit.labelText = "EXIT";
   hallwayExit.angle = 360;
   bridgeExit.desc = ["BridgeS5", 1655, 230];
   bridgeExit.labelText = "GO LEFT";
   bridgeExit.angle = 0;
}
function init2()
{
   initSquids();
   this.onEnterFrame = doSquids;
}
function initSquids()
{
   var _loc2_ = undefined;
   squids = [];
   for(var _loc3_ in this)
   {
      _loc2_ = this[_loc3_];
      if(typeof _loc2_ != "movieclip" || _loc2_.funcName != "enemyHit")
      {
         continue;
      }
      squids.push(_loc2_);
      _loc2_.timer = Math.floor(120 * Math.random());
      _loc2_.id = null;
   }
}
function doSquids()
{
   var _loc1_ = undefined;
   for(var _loc2_ = squids.length - 1; _loc2_ >= 0; _loc2_--)
   {
      _loc1_ = squids[_loc2_];
      if(_loc1_.id == null && --_loc1_.timer <= 0)
      {
         _loc1_.id = "hit";
         _loc1_.play();
      }
      else if(_loc1_._currentframe == _loc1_._totalframes)
      {
         _loc1_.gotoAndStop(2);
         _loc1_.id = null;
         _loc1_.timer = 120;
      }
   }
}
baseGround = 958;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Galley Stage 5";
roomNo = 581;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
var squids;
