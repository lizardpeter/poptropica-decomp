function init()
{
   bgVector.onRollOver = function()
   {
      _root.pointer.gotoAndStop("arrow");
   };
   initLocs();
   next_t = 20;
   this.onEnterFrame = doUpdate;
}
function initLocs()
{
   locs = new Array();
   var _loc2_ = 0;
   var _loc3_ = this["l" + _loc2_];
   while(_loc3_ != null)
   {
      locs[_loc2_] = _loc3_;
      _loc2_ = _loc2_ + 1;
      _loc3_ = this["l" + _loc2_];
   }
}
function doUpdate()
{
   t++;
   if(t < next_t || locs.length == 0)
   {
      return undefined;
   }
   next_t = t + 20 - 5 * redHits;
   mkSnake();
}
function mkSnake()
{
   var _loc2_;
   if(redSnake == false && Math.random() < 0.2)
   {
      redSnake = true;
      _loc2_ = this.attachMovie("RedSnake","s" + objCount,objCount++);
      _loc2_.hold = 10;
      _loc2_.red = true;
   }
   else
   {
      _loc2_ = this.attachMovie("Snake","s" + objCount,objCount++);
      _loc2_.hold = 31 + 80 * Math.random();
   }
   var _loc3_ = MovieClip(mySplice(locs,Math.floor(locs.length * Math.random())));
   _loc2_.myLoc = _loc3_;
   _loc2_._x = _loc3_._x;
   _loc2_._y = _loc3_._y;
   if(Math.random() < 0.5)
   {
      _loc2_.dir = -1;
      _loc2_._xscale *= -1;
   }
   else
   {
      _loc2_.dir = 1;
   }
   _loc2_.swapDepths(Math.ceil(1000 + 10 * _loc2_._y));
   _loc2_.stop();
   _loc2_.onEnterFrame = doSnake;
}
function doSnake()
{
   var _loc3_ = this._currentframe;
   if(_loc3_ == IDLE)
   {
      if(--this.hold <= 0)
      {
         delete this.onPress;
         delete this.onRollOver;
         this.gotoAndStop(EXIT);
      }
   }
   if(this.hit._currentframe < this.hit._totalframes)
   {
      return undefined;
   }
   if(_loc3_ == ENTER)
   {
      this.nextFrame();
      this.onPress = hitSnake;
      this.onRollOver = _root.useArrow;
   }
   else if(_loc3_ == HIT)
   {
      if(--this.hold <= 0)
      {
         this.gotoAndStop(EXIT);
      }
   }
   else if(_loc3_ == EXIT)
   {
      if(this.red == true)
      {
         redSnake = false;
      }
      locs.push(this.myLoc);
      this.removeMovieClip();
   }
}
function doWin()
{
   delete this.onEnterFrame;
   this.t = 0;
   this.onEnterFrame = function()
   {
      if(this.t++ > 20)
      {
         delete this.onEnterFrame;
         _root.camera.scene.openWall();
      }
   };
}
function hitSnake()
{
   delete this.onPress;
   delete this.onRollOver;
   this.gotoAndStop(HIT);
   this.hold = 3;
   if(this.red == true)
   {
      redHits++;
      if(redHits == 3)
      {
         doWin();
      }
   }
}
function mySplice(a, i)
{
   var _loc2_ = a[i];
   a[i] = a[a.length - 1];
   a.length -= 1;
   return _loc2_;
}
var ENTER = 1;
var IDLE = 2;
var HIT = 3;
var EXIT = 4;
var locs;
var t = 0;
var next_t;
var objCount = 0;
var maskDepth = 9999999;
var redHits = 0;
var redSnake = false;
init();
