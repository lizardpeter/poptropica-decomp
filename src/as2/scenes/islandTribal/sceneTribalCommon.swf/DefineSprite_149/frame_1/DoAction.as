function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandTribal/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.blankNPC(char1);
   _root.nextFrame();
}
function init()
{
   _root.checkNPCFriend(char1);
   sharedContent.makeWaterDrops();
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
roomName = "Tribal Common";
roomNo = 0;
jerseyNum = 440;
bonusOutfitNum = 441;
medalNum = 1027;
loadSharedContent();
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
mmoRoomName = "Tribal Common";
startX = char._x;
startY = char._y;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
