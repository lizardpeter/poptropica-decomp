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
   loadSharedContent();
}
function init()
{
   sharedContent.makeWater(2940);
   sharedContent.addOxygenStream(150,3014,-6,4);
   sharedContent.addOxygenStream(382,3355,0,-4);
   sharedContent.addOxygenStream(283,4165,0,0);
   bigBox.platform = boxPlat;
   smallBox.buoyancy = -10;
   sharedContent.addFloat(bigBox);
   sharedContent.addFloat(smallBox,true);
   shipExit.desc = ["ShipwreckMain",2365,280];
   shipExit.labelText = "EXIT";
   shipExit.angle = 90;
   ballroomExit.desc = ["BallroomS3",214,2540];
   ballroomExit.labelText = "ENTER";
   ballroomExit.angle = 360;
   ballroomExit._visible = false;
}
function init2()
{
   valve.onRollOver = _root.useArrow;
   valve.onPress = function()
   {
      this.onEnterFrame = checkValveDist;
      char.clickClipTarget(this);
   };
}
function checkValveDist()
{
   var _loc3_ = char._x - this._x;
   var _loc2_ = char._y - 40 - this._y;
   if(char.targetClip != this)
   {
      delete this.onEnterFrame;
      return undefined;
   }
   if(Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_) < 50)
   {
      delete this.onEnterFrame;
      reachedValve();
   }
}
function reachedValve()
{
   char.trackingClip = false;
   delete valve.onPress;
   delete valve.onRollOver;
   valve.onEnterFrame = function()
   {
      this._rotation += 2;
      if(this._rotation >= 32)
      {
         delete this.onEnterFrame;
         _root.camera.scene.makeSpray(valveSpray,-6,-4);
         _root.camera.scene.onEnterFrame = raiseWater;
      }
   };
}
function raiseWater()
{
   water.waterLevel -= 1;
   if(water.waterLevel <= 2840)
   {
      delete this.onEnterFrame;
      ballroomExit._visible = true;
   }
}
baseGround = 4400;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Hallway Stage 3";
roomNo = 578;
medalNum = 1024;
var smokeBlur = [new flash.filters.BlurFilter(4,4,2)];
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
