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
}
function init2()
{
   day2content.CharIntoBat();
   if(!char.avatar.checkEvent("vampire_day2GotMandrake"))
   {
      mandrake.onRollOver = function()
      {
         _root.useArrow();
      };
      mandrake.onRollOut = function()
      {
         _root.pointer.gotoAndStop("target");
      };
      mandrake.onPress = function()
      {
         if(DistanceFrom(day2content.charBat, this) < 200)
         {
            day2content.GetItem("mandrake");
            char.avatar.completeEvent("vampire_day2GotMandrake");
            this._visible = false;
         }
      };
   }
   else
   {
      mandrake._visible = false;
   }
   cliffExit.onRelease = function()
   {
      day2content.ExitBat(this);
   };
}
function DistanceFrom($char, $target)
{
   return Math.sqrt(($target._x - $char._x) * ($target._x - $char._x) + ($target._y - $char._y) * ($target._y - $char._y));
}
loadDay2Content();
baseGround = 665;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Cave";
roomNo = 606;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
