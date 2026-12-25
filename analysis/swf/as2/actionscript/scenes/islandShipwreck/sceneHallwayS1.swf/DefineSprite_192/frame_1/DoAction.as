function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandShipwreck/assets/sharedContent.swf");
}
function makeSparks(mc, dx, dy)
{
   mc.clips = [];
   if(dx == undefined)
   {
      mc.dx = 0;
   }
   else
   {
      mc.dx = dx;
   }
   if(dy == undefined)
   {
      mc.dy = 0;
   }
   else
   {
      mc.dy = dy;
   }
   mc.onEnterFrame = doSparks;
}
function makeSmoke(mc, dx, dy)
{
   mc.filters = smokeBlur;
   if(dx == undefined)
   {
      mc.dx = 0;
   }
   else
   {
      mc.dx = dx;
   }
   if(dy == undefined)
   {
      mc.dy = 0;
   }
   else
   {
      mc.dy = dy;
   }
   mc.t = 0;
   mc.clips = [];
   mc.onEnterFrame = doSmoke;
}
function makeSteam(mc, dx, dy)
{
   if(dx == undefined)
   {
      mc.dx = 0;
   }
   else
   {
      mc.dx = dx;
   }
   if(dy == undefined)
   {
      mc.dy = 0;
   }
   else
   {
      mc.dy = dy;
   }
   mc.t = 0;
   mc.clips = [];
   mc.onEnterFrame = doSteam;
}
function makeSpray(mc, dx, dy, rate)
{
   if(dx == undefined)
   {
      mc.dx = 0;
   }
   else
   {
      mc.dx = dx;
   }
   if(dy == undefined)
   {
      mc.dy = 0;
   }
   else
   {
      mc.dy = dy;
   }
   if(rate == undefined)
   {
      mc.rate = 1;
   }
   else
   {
      mc.rate = rate;
   }
   mc.t = 0;
   mc.clips = [];
   mc.onEnterFrame = doSpray;
}
function doSmoke()
{
   var _loc4_ = this.getNextHighestDepth();
   var _loc2_ = this.attachMovie("SmokeClip","shipEffect" + _loc4_,_loc4_);
   _loc2_._x = -4 + 8 * Math.random();
   _loc2_._y = -2 + 4 * Math.random();
   _loc2_.vx = this.dx - 1 + 2 * Math.random();
   _loc2_.vy = this.dy - 3 + 1 * Math.random();
   _loc2_._xscale = _loc2_._yscale = 80 + 30 * Math.random();
   _loc2_._alpha = 50;
   this.clips.push(_loc2_);
   var _loc3_ = this.clips.length - 1;
   while(_loc3_ >= 0)
   {
      _loc2_ = this.clips[_loc3_];
      _loc2_._x += _loc2_.vx;
      _loc2_._y += _loc2_.vy;
      _loc2_._alpha -= 2;
      _loc3_ = _loc3_ - 1;
   }
   if(this.clips[0]._alpha <= 4)
   {
      this.clips[0].removeMovieClip();
      this.clips.shift();
   }
}
function doSteam()
{
   var _loc4_ = this.getNextHighestDepth();
   var _loc2_ = this.attachMovie("SteamClip","shipEffect" + _loc4_,_loc4_);
   _loc2_._x = -4 + 8 * Math.random();
   _loc2_._y = -2 + 4 * Math.random();
   _loc2_.vx = this.dx - 1 + 2 * Math.random();
   _loc2_.vy = this.dy - 3 + 1 * Math.random();
   _loc2_._xscale = _loc2_._yscale = 80 + 30 * Math.random();
   _loc2_._alpha = 50;
   this.clips.push(_loc2_);
   var _loc3_ = this.clips.length - 1;
   while(_loc3_ >= 0)
   {
      _loc2_ = this.clips[_loc3_];
      _loc2_._x += _loc2_.vx;
      _loc2_._y += _loc2_.vy;
      _loc2_._alpha -= 2;
      _loc3_ = _loc3_ - 1;
   }
   if(this.clips[0]._alpha <= 4)
   {
      this.clips[0].removeMovieClip();
      this.clips.shift();
   }
}
function doSpray()
{
   var _loc4_;
   var _loc2_;
   if(this.t++ % this.rate == 0)
   {
      _loc4_ = this.getNextHighestDepth();
      _loc2_ = this.attachMovie("Drip","shipEffect" + _loc4_,_loc4_);
      _loc2_._x = -4 + 8 * Math.random();
      _loc2_._y = -2 + 4 * Math.random();
      _loc2_.vx = this.dx - 1 + 2 * Math.random();
      _loc2_.vy = this.dy - 1 + 2 * Math.random();
      _loc2_._xscale = _loc2_._yscale = 60;
      this.clips.push(_loc2_);
   }
   var _loc3_ = this.clips.length - 1;
   while(_loc3_ >= 0)
   {
      _loc2_ = this.clips[_loc3_];
      _loc2_._x += _loc2_.vx;
      _loc2_._y += _loc2_.vy;
      _loc2_.vy += 0.5;
      _loc2_._xscale = _loc2_._yscale -= 2;
      _loc3_ = _loc3_ - 1;
   }
   if(this.clips[0]._xscale <= 2)
   {
      this.clips[0].removeMovieClip();
      this.clips.shift();
   }
}
function doSparks()
{
   var _loc2_;
   var _loc5_;
   var _loc7_;
   var _loc6_;
   if(Math.random() < 0.1)
   {
      _loc5_ = this.getNextHighestDepth();
      _loc2_ = this.createEmptyMovieClip("spark" + _loc5_,_loc5_);
      _loc2_._x = -6 + 12 * Math.random();
      _loc2_._y = -6 + 12 * Math.random();
      _loc7_ = 3 + 3 * Math.random();
      _loc6_ = 3 + 3 * Math.random();
      _loc2_._rotation = 360 * Math.random();
      _loc2_.lineStyle(1,16776960);
      _loc2_.lineTo(_loc7_,_loc6_);
      _loc2_.lineTo(_loc7_ - 5 + 10 * Math.random(),_loc6_ - 5 + 10 * Math.random());
      _loc2_.vx = -3 + 6 * Math.random();
      _loc2_.vy = -3 + 6 * Math.random();
      _loc2_.t = 8 + Math.floor(16 * Math.random());
      this.clips.push(_loc2_);
   }
   var _loc4_ = this.clips.length - 1;
   var _loc3_ = _loc4_;
   while(_loc3_ >= 0)
   {
      _loc2_ = this.clips[_loc3_];
      if(_loc2_.t-- <= 0)
      {
         _loc2_.removeMovieClip();
         this.clips[_loc3_] = this.clips[_loc4_];
         this.clips.length = _loc4_--;
      }
      else
      {
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
      }
      _loc3_ = _loc3_ - 1;
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(100,200,0,0,"specific",1,null,16768401,10066329,"squint","rat","shadow1","oldPilot","bald","oldPilot","oldPilot",1,1,"oldPilot",1);
   char1.avatar.nextFrame();
   loadSharedContent();
}
function init()
{
   if(char._x > 3900)
   {
      char._x = 3900;
   }
   sharedContent.makeWater(waterClip._y,waterClip);
   sharedContent.addFloat(box);
   bridgeExit.desc = ["BridgeS1",1511,1202];
   bridgeExit.labelText = "ENTER";
   bridgeExit.angle = 360;
   shipExit.desc = ["ShipwreckMain",3450,2110];
   shipExit.labelText = "EXIT";
   shipExit.angle = 360;
   cabinExit.desc = ["Cabin",57,436];
   cabinExit.labelText = "ENTER";
   cabinExit.angle = 360;
   if(!char.avatar.checkEvent("shipwreck_doorsOpened"))
   {
      cabinExit.targetFunction = sayLocked;
   }
   door1.targetFunction = door2.targetFunction = door3.targetFunction = door4.targetFunction = door5.targetFunction = sayBroken;
   door1.onRollOver = door2.onRollOver = door3.onRollOver = door4.onRollOver = door5.onRollOver = _root.useArrow;
   door1.onRelease = door2.onRelease = door3.onRelease = door4.onRelease = door5.onRelease = doRoomClick;
   boilerDoor.targetFunction = sayBlocked;
   boilerDoor.onRollOver = _root.useArrow;
   boilerDoor.onRelease = doRoomClick;
   galleyDoor.targetFunction = sayBlocked;
   galleyDoor.onRollOver = _root.useArrow;
   galleyDoor.onRelease = doRoomClick;
   ballroomDoor.targetFunction = sayBlocked;
   ballroomDoor.onRollOver = _root.useArrow;
   ballroomDoor.onRelease = doRoomClick;
}
function doRoomClick()
{
   char.clickClipTarget(this);
}
function sayLocked()
{
   _root.manualSay(char,"It\'s locked. I\'ll need to\nfind a way to unlock\nthis door.");
}
function sayBlocked()
{
   _root.manualSay(char,"I can\'t get in. The boxes\nare blocking the door.");
}
function sayBroken()
{
   _root.manualSay(char,"The door handle is\nbroken.");
}
function init2()
{
   makeSparks(sparks1);
   makeSparks(sparks2);
   makeSmoke(smoke,-1,-2);
   makeSpray(spray,-10,-4);
}
baseGround = 1315;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hallway Stage 1";
roomNo = 578;
wrenchNum = 400;
gadgetNum = 401;
suitNum = 402;
medalNum = 1024;
var smokeBlur = [new flash.filters.BlurFilter(4,4,2)];
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
