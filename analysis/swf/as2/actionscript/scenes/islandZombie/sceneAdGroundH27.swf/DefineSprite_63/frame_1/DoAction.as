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
leftLimit = sizeGuide._x;
rightLimit = 776;
upLimit = sizeGuide._y;
downLimit = 480;
sizeGuide._visible = false;
roomName = "Ad Ground Horizontal";
ad = true;
_root.makeBackground();
_root.makeForeground();
fg.blendMode = "multiply";
_root.loadSceneChars(0);
