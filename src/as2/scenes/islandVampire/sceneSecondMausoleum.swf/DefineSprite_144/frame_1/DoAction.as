function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVampire/assets/sharedContent.swf");
}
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
   doRandomLightning = false;
   castleExit.onRelease = function()
   {
      day2content.ExitBat(this);
   };
}
function init2()
{
   day2content.CharIntoBat();
   this.onEnterFrame = CheckMaze;
   if(!char.avatar.checkEvent("vampire_day2GotWolfsbane"))
   {
      wolfsbane.onRollOver = function()
      {
         _root.useArrow();
      };
      wolfsbane.onRollOut = function()
      {
         _root.pointer.gotoAndStop("target");
      };
      wolfsbane.onPress = function()
      {
         if(DistanceFrom(day2content.charBat, this) < 60)
         {
            day2content.GetItem("wolfsbane");
            char.avatar.completeEvent("vampire_day2GotWolfsbane");
            this._visible = false;
         }
      };
   }
   else
   {
      wolfsbane._visible = false;
   }
}
function CheckMaze() /*: 7 */
{
   if(maze.hitTest(day2content.charBat._x + _root.camera._x + _root._x, day2content.charBat._y + _root.camera._y + _root._y, true))
   {
      delete this.onEnterFrame;
      _root.showSound("ouch", day2content.charBat._x, day2content.charBat._y);
      day2content.charBat.LoseControl();
      com.greensock.TweenLite.to(day2content.charBat, 0.7, {_x: char._x, _y: char._y - 40, onComplete: Reset, onCompleteParams: [this]});
   }
}
function Reset($scene)
{
   _root.trc("resetting : " + $scene);
   $scene.onEnterFrame = CheckMaze;
   day2content.charBat.RegainControl();
}
function DistanceFrom($char, $target)
{
   return Math.sqrt(($target._x - $char._x) * ($target._x - $char._x) + ($target._y - $char._y) * ($target._y - $char._y));
}
vampireNovelNum = 410;
crowbarNum = 411;
glassEyeNum = 412;
armoryKeyNum = 413;
crossbowNum = 414;
notebookNum = 415;
garlicNum = 416;
wolfsbaneNum = 417;
mandrakeNum = 418;
amuletNum = 419;
logNum = 420;
rootBookNum = 421;
syringeNum = 422;
cageKeyNum = 423;
bucketNum = 424;
medalNum = 1025;
loadSharedContent();
loadDay2Content();
baseGround = 473;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "SecondMausoleum";
roomNo = 608;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
