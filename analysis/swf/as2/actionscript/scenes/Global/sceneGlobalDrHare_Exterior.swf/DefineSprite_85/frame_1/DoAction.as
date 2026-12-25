function startup()
{
   _root.makeForeground();
   _root.makeBackdrop();
   _root.makeBackground();
   _root.loadSceneChars(0);
   carrots.onRollOver = _root.useArrow;
   carrots.onRelease = function()
   {
      _root.takeClick._visible = true;
      char.clickClipTarget(carrotTarget);
   };
   carrotTarget.targetFunction = function()
   {
      _root.manualSay(char,"Carrots? Uh oh, \nthis can’t be good.");
      char.sayFunction = function()
      {
         char.sayFunction = function()
         {
            _root.takeClick._visible = false;
            char.sayFunction = null;
         };
         _root.manualSay(char,"Dr. Hare is \nup to something!");
      };
   };
}
function init()
{
   trace("init()");
}
function init2()
{
   trace("init2()");
   _root.trackCampaign("Dr Hare","EnteredBuilding");
   var _loc6_ = char.avatar.FunBrain_so.data.lastRoom;
   var _loc5_ = new Array(_loc6_,char.avatar.FunBrain_so.data[_loc6_ + "xPos"],char.avatar.FunBrain_so.data[_loc6_ + "yPos"]);
   var _loc4_;
   var _loc3_ = 0;
   while(_loc3_ < 3)
   {
      _loc4_ = this["exitDoor" + _loc3_];
      if(_loc4_)
      {
         _loc4_.desc = _loc5_;
         _loc4_.island = char.avatar.FunBrain_so.data.lastIsland;
      }
      _loc3_ = _loc3_ + 1;
   }
}
function initChars()
{
   trace("initChars()");
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
   char._xscale = -100;
}
var baseGround = char._y + 40;
var gravity = 1.5;
var leftLimit = - panBoundingBox._x;
var rightLimit = panBoundingBox._x + panBoundingBox._width;
var upLimit = 0;
var downLimit = 1160;
var roomName = "Dr Hare Exterior";
var roomNo = 0;
startup();
