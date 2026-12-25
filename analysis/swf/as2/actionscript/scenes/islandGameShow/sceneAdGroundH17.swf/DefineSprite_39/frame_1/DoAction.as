function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
}
function init2()
{
}
baseGround = char._y;
gravity = 1.5;
leftLimit = 0;
rightLimit = 776;
upLimit = 0;
downLimit = 480;
ad = true;
roomName = "Ad Ground Horizontal";
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
