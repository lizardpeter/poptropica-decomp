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
rightLimit = 960;
upLimit = sizeGuide._y;
downLimit = 620;
sizeGuide._visible = false;
roomName = "Ad Ground Horizontal";
ad = true;
_root.makeBackground();
if(bdVector)
{
   _root.makeBackdrop();
}
if(fgVector)
{
   _root.makeForeground();
}
_root.loadSceneChars(0);
