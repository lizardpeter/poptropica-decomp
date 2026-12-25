function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.blankNPC(char1);
   loadSharedContent();
}
function init()
{
   _root.checkNPCFriend(char1);
   exitClick.desc = ["ShipwreckMain", 502, 2400];
   exitClick.angle = 360;
   exitClick.labelText = "EXIT";
}
function init2()
{
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Shipwreck Common";
roomNo = 575;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
useTargetControl = true;
common = true;
if(_root._url.substr(0, _root._url.indexOf(":")) == "file" || _root._url.substr(0, _root._url.indexOf(".")) == "http://feta" || _root._url.substr(0, _root._url.indexOf(".")) == "http://localhost/pop/base")
{
   red5 = false;
   chatRoom = false;
}
else
{
   red5 = true;
   chatRoom = true;
}
mmoRoomName = "Shipwreck Common";
startX = char._x;
startY = char._y;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
