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
   greatHallExit.onRelease = function()
   {
      day2content.ExitBat(this);
   };
}
function init2()
{
   day2content.CharIntoBat();
   if(!char.avatar.checkEvent("vampire_day2GotGarlic"))
   {
      garlic.onRollOver = function()
      {
         _root.useArrow();
      };
      garlic.onRollOut = function()
      {
         _root.pointer.gotoAndStop("target");
      };
      garlic.onPress = function()
      {
         if(DistanceFrom(day2content.charBat, this) < 140)
         {
            day2content.GetItem("garlic");
            char.avatar.completeEvent("vampire_day2GotGarlic");
            this._visible = false;
         }
      };
   }
   else
   {
      garlic._visible = false;
   }
   floorBarrier.onEnterFrame = function()
   {
      if(this.hitTest(_root.camera.scene.day2content.charBat._x + _root.camera._x + _root._x, _root.camera.scene.day2content.charBat._y + _root.camera._y + _root._y, true))
      {
         KnockBatBack();
      }
   };
}
function KnockBatBack() /*: 5 */
{
   _root.trc("BUMP!");
   _root.showSound("ouch", day2content.charBat._x, day2content.charBat._y);
   day2content.charBat.LoseControl();
   com.greensock.TweenLite.to(day2content.charBat, 0.7, {_x: char._x, _y: char._y - 40, onComplete: Reset});
}
function DistanceFrom($char, $target)
{
   return Math.sqrt(($target._x - $char._x) * ($target._x - $char._x) + ($target._y - $char._y) * ($target._y - $char._y));
}
function Reset()
{
   code.Spider.testHit = true;
   day2content.charBat.RegainControl();
}
loadDay2Content();
baseGround = 460;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Attic";
roomNo = 610;
var spiders = [];
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
