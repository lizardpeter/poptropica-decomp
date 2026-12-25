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
   setLasers();
}
function init2()
{
}
function setLasers()
{
   lasers1.itemFrame = "lasertaggreen";
   lasers2.itemFrame = "lasertagred";
   i = 1;
   while(i <= 2)
   {
      lasers = this["lasers" + i];
      lasers.onRollOver = _root.useArrow;
      lasers.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      lasers.targetFunction = function()
      {
         char.avatar.itemFrame = this.itemFrame;
         char.avatar.loadPart("item",this.itemFrame);
         char.avatar.savePartsToSO();
         char.action("saluteend");
         useTargetControl = true;
      };
      i++;
   }
   exit.targetFunction = function()
   {
      if(char.avatar.itemFrame == lasers1.itemFrame || char.avatar.itemFrame == lasers2.itemFrame)
      {
         char.avatar.itemFrame = 1;
         char.avatar.savePartsToSO();
      }
      char.exitRoom(this);
   };
}
baseGround = char._y;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Boardwalk Common";
roomNo = 654;
useTargetControl = true;
common = true;
if(_root._url.substr(0,_root._url.indexOf(":")) == "file" || _root._url.substr(0,_root._url.indexOf(".")) == "http://feta" || _root._url.substr(0,_root._url.indexOf(".")) == "http://localhost/pop/base")
{
   red5 = false;
   chatRoom = false;
}
else
{
   red5 = true;
   chatRoom = true;
}
mmoRoomName = "Boardwalk Common";
startX = char._x;
startY = char._y;
_root.makeBackground();
_root.makeForeground();
_root.convertToBitmap(darkness);
darkness.blendMode = "multiply";
darkness.swapDepths(5000);
_root.loadSceneChars(1);
