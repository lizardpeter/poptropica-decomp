function loadDay2Content()
{
   createEmptyMovieClip("day2content", fg.getDepth() - 1);
   day2content.loadMovie("scenes/islandVampire/assets/day2Content.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkEvent("vampire_day2Start") && !char.avatar.checkEvent("vampire_day2Complete"))
   {
      day2content.CharIntoBat();
      rightExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      leftExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
   }
}
function init2()
{
}
loadDay2Content();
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
_root.loadSceneChars(0);
