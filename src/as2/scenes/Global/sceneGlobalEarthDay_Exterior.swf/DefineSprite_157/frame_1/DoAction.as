function startup()
{
   _root.makeForeground();
   _root.makeBackdrop();
   _root.makeBackground();
   _root.loadSceneChars(0);
}
function init()
{
}
function init2()
{
   _root.gActivityTimer.addEvent(gCampaignName, "TotalTime", [gCampaignName, "EnteredBuilding"]);
   _root.gActivityTimer.addScene("EarthDay");
   _root.trackCampaign(gCampaignName, "EnteredBuilding");
   var _loc2_ = char.avatar.FunBrain_so.data.lastRoom;
   var _loc3_ = new Array(_loc2_, char.avatar.FunBrain_so.data[_loc2_ + "xPos"], char.avatar.FunBrain_so.data[_loc2_ + "yPos"]);
   exitHit.desc = _loc3_;
   char1.onPress = function()
   {
      _root.manualSay(char1, "Don't be an Energy Hog!");
   };
}
function initChars()
{
   trace("initChars()");
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
var baseGround = char._y;
var gravity = 1.5;
var leftLimit = -panBoundingBox._x;
var rightLimit = panBoundingBox._x + panBoundingBox._width;
var upLimit = 0;
var downLimit = panBoundingBox._height;
var roomName = "Earth Day Exterior";
var roomNo = 0;
var gCampaignName = "EarthDay";
startup();
