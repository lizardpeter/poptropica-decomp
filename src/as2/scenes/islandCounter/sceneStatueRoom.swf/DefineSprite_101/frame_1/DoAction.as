function init()
{
   darkness.swapDepths(getNextHighestDepth());
   initCams();
   if(char.avatar.checkEvent("cf_turnedDay"))
   {
      setDay();
      char1._visible = true;
   }
   else if(char.avatar.checkEvent("cf_turnedNight"))
   {
      char1._visible = false;
      darkness._visible = true;
      init2 = initGame;
   }
   else
   {
      setDay();
      char1._visible = false;
   }
}
function setDay()
{
   char1.interaction = "phrase";
   char1.talkyText = "These statues are beautiful!";
}
function initGame()
{
   canvas = this.createEmptyMovieClip("can", getNextHighestDepth());
   initHides();
   hideIndex = 0;
   hidden = false;
   this.onEnterFrame = run;
}
function initCams()
{
   cam0.init(50, 50, 1);
   cam1.init(25, 40, 1.5);
   cam2._xscale = -100;
   cam2.init(-50, -80, 0.5);
   cam3.init(45, 70, 0);
   cam4._xscale = -100;
   cam4.init(-30, -60, 0.5);
   cam5._xscale = -100;
   cam5.init(-40, -50, 1.5);
}
function run()
{
   charx = char._x;
   chary = char._y - 50;
   hidden = false;
   testHide();
   canvas.clear();
   canvas.lineStyle(4, 10027008, 70);
   doBeam(cam0);
   doBeam(cam1);
   doBeam(cam2);
   doBeam(cam3);
   doBeam(cam4);
   doBeam(cam5);
}
function doBeam(c)
{
   var _loc3_ = RAD_PER_DEG * c._rotation;
   var _loc4_ = Math.cos(_loc3_);
   var _loc2_ = -Math.sin(_loc3_);
   var _loc7_ = c._x + _loc4_ * c.xlens - _loc2_ * c.ylens;
   var _loc6_ = c._y + _loc4_ * c.ylens + _loc2_ * c.xlens;
   canvas.moveTo(_loc7_, _loc6_);
   if(hidden == false)
   {
      _loc5_ = getCircleHit(_loc7_, _loc6_, _loc4_, _loc2_);
      if(_loc5_ != null)
      {
         canvas.lineTo(charx + _loc5_.x, chary + _loc5_.y);
         if(!losing)
         {
            doLose();
         }
         return;
      }
   }
   var _loc8_ = _loc7_ - 1 / Math.tan(_loc3_) * (maxY - _loc6_);
   canvas.lineTo(_loc8_, maxY);
}
function doLose()
{
   losing = true;
   _root.takeClick._visible = true;
   char.targetX = char._x;
   canvas.wait = 0;
   canvas.onEnterFrame = function()
   {
      this.wait++;
      this._visible = !this._visible;
      if(this.wait > 50)
      {
         delete this.onEnterFrame;
         _root.popup("counter/lose.swf");
      }
   };
}
function testHide()
{
   var _loc1_ = hides[hideIndex];
   if(charx < _loc1_._x)
   {
      if(hideIndex > 0)
      {
         hideIndex--;
         testHide();
      }
   }
   else if(charx < _loc1_._x + _loc1_._width)
   {
      if(char._y - 90 > _loc1_._y)
      {
         hidden = true;
      }
   }
   else
   {
      _loc2_ = hideIndex + 1;
      if(_loc2_ < hides.length)
      {
         if(charx > hides[_loc2_]._x)
         {
            hideIndex = _loc2_;
            testHide();
         }
      }
   }
}
function initHides()
{
   var _loc3_ = 0;
   var _loc2_ = this["h" + _loc3_];
   hides = new Array();
   while(_loc2_ != null)
   {
      hides[_loc3_] = _loc2_;
      _loc2_._visible = false;
      _loc3_++;
      _loc2_ = this["h" + _loc3_];
   }
}
function getCircleHit(lx, ly, dx, dy) /*: 12 11 10 7 6 */
{
   var _loc5_ = charx - lx;
   var _loc3_ = chary - ly;
   if(_loc3_ < 0)
   {
      return null;
   }
   var _loc4_ = _loc5_ * dx + _loc3_ * dy;
   var _loc2_ = _loc4_ * dx - _loc5_;
   var _loc1_ = _loc4_ * dy - _loc3_;
   if(_loc2_ * _loc2_ + _loc1_ * _loc1_ < 2500)
   {
      return {x: _loc2_, y: _loc1_};
   }
   return null;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(600, 600, 0, 0, "specific", 1, null, 16506822, 13672258, "open", 15, 1, "patron1", 10, "patron1", "patron1", 1, 1, 1, 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
baseGround = 552;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Statue Room";
roomNo = 211;
hasItems = false;
darkness._visible = false;
var RAD_PER_DEG = -0.017453292519943295;
var maxY = baseGround + 8;
var cams;
var canvas;
var charx;
var chary;
var hideIndex;
var hides;
var hidden;
var losing = false;
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
