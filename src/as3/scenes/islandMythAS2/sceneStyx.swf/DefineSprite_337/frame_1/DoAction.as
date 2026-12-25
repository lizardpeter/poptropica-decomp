function init()
{
   mkBg();
   mkFg();
   shore._visible = false;
   water.swapDepths(100000);
   objs = new Array();
   initBoat();
}
function init2()
{
   nextObj = 30 * Math.random();
   myTop.onEnterFrame = myBot.onEnterFrame = bg.onEnterFrame = doScroll;
   boat.onEnterFrame = doBoat;
   index = 0;
   round = 0;
   this.onEnterFrame = doUpdate;
}
function initBoat()
{
   boat.vr = -0.5;
   boat.vy = -1;
   boat.cy = boat.by = boat._y;
   boat.fy = boat.by - 4;
   boat.ca = 0;
   boat._rotation = 4;
   plat.dy = plat._y - boat._y;
   plat._rotation = boat._rotation - 10;
}
function doBoat()
{
   if(char.currentHit == plat)
   {
      boat.ca = 5 + (char._x - plat._x) / 24;
      boat.by = boat.cy;
   }
   else
   {
      boat.ca = 5;
      boat.by = boat.fy;
   }
   boat.vr -= (boat._rotation - boat.ca) / 32;
   boat.vy -= (boat._y - boat.by) / 32;
   if(Math.abs(boat.vr) > 0.64)
   {
      boat.vr *= 0.8;
   }
   if(Math.abs(boat.vy) > 1)
   {
      boat.vy *= 0.8;
   }
   boat._y += boat.vy;
   boat._rotation += boat.vr;
   plat._rotation = boat._rotation - 10;
   plat._y = boat._y + plat.dy;
}
function doUpdate()
{
   for(var _loc2_ = objs.length - 1; _loc2_ >= 0; _loc2_--)
   {
      objs[_loc2_]._x -= vx;
   }
   if(++t > nextObj)
   {
      _loc3_ = pattern[index];
      if(_loc3_ == SKULL)
      {
         makeSkull();
      }
      else if(_loc3_ == CROC)
      {
         makeCroc();
      }
      else if(_loc3_ == ROCK)
      {
         makeStalag();
      }
      nextObj = t + 60;
      if(++index >= pattern.length)
      {
         round++;
         if(round > 4)
         {
            pattern.length = 0;
            if(round > 5)
            {
               doWin();
            }
         }
         else
         {
            index = 0;
         }
      }
   }
   else
   {
      delObj();
   }
   if(char._y > water._y + 14)
   {
      doSplash(char._x, char._y);
      delete this.onEnterFrame;
      doLose();
   }
   else if(char.hurting == false)
   {
      testHits();
   }
}
function testHits()
{
   var _loc1_ = undefined;
   for(var _loc2_ = objs.length - 1; _loc2_ >= 0; _loc2_--)
   {
      _loc1_ = objs[_loc2_];
      if(_loc1_.rect != null)
      {
         if(_loc1_.rect.hitTest(char) == true)
         {
            if(char._x > _loc1_._x)
            {
               char.hitChar(-8, -14, 10, "ouch");
            }
            else
            {
               char.hitChar(-8, -14, -10, "ouch");
            }
         }
      }
      else if(_loc1_.hitTest(char.hit) == true)
      {
         if(char._x > _loc1_._x)
         {
            char.hitChar(-8, -14, 10, "ouch");
         }
         else
         {
            char.hitChar(-8, -14, -10, "ouch");
         }
      }
   }
}
function doScroll()
{
   this.clip1._x -= vx * this.rate;
   this.clip2._x -= vx * this.rate;
   if(this.clip1._x < -this.clip1._width)
   {
      this.clip1._x = this.clip2._x + this.clip2._width;
   }
   else if(this.clip2._x < -this.clip2._width)
   {
      this.clip2._x = this.clip1._x + this.clip1._width;
   }
}
function makeSkull()
{
   var _loc2_ = this.attachMovie("Skull", "s" + objCount, objCount++);
   _loc2_._xscale = _loc2_._yscale = 75;
   _loc2_._x = 700 + 100 * Math.random();
   _loc2_._y = 0;
   _loc2_.r = 1.5707963267948966 / (_loc2_._x - boat._x);
   objs.push(_loc2_);
   _loc2_.onEnterFrame = doSkull;
}
function doSkull()
{
   this._y = 300 * Math.cos(this.r * (this._x - boat._x));
   this._x -= 4;
}
function makeStalag()
{
   var _loc2_ = this.attachMovie("Stalag", "s" + objCount, objCount++);
   if(Math.random() < 0.5)
   {
      _loc2_._xscale = -50;
   }
   else
   {
      _loc2_._xscale = 50;
   }
   _loc2_._y = MIN_Y;
   _loc2_._yscale = 50;
   _loc2_.stop();
   _loc2_._x = 800;
   _loc2_.vy = 0;
   _loc2_.onEnterFrame = doShake;
   objs.push(_loc2_);
}
function makeCroc()
{
   var _loc2_ = this.attachMovie("Croc", "c" + objCount, objCount++);
   _loc2_._x = 800;
   _loc2_.by = _loc2_._y = water._y - 20;
   _loc2_.t = 0;
   _loc2_.rect._alpha = 0;
   _loc2_.rect._x = _loc2_.head._x;
   _loc2_.rect._y = _loc2_.head._y;
   _loc2_.onEnterFrame = surface;
   objs.push(_loc2_);
}
function surface()
{
   if(Math.abs(this._x - char._x) < 200)
   {
      this.onEnterFrame = dip;
   }
}
function dip()
{
   this._y = this.by + 30 * Math.sin(this.t);
   this.t += 0.4;
   if(this.t >= 3.141592653589793)
   {
      this.t = 0;
      crocSplash(this._x + 100, water._y);
      this.onEnterFrame = attack;
   }
}
function attack()
{
   this._y = this.by - 50 * Math.sin(this.t - 0.2);
   sin = Math.abs(Math.sin(this.t));
   this.head._rotation = this.rect._rotation = 60 * sin;
   this.head.jaw._rotation = -40 * Math.abs(sin);
   this.t += 0.1;
   if(Math.abs(this.t - 1.5707963267948966) < 0.1)
   {
      if(Math.abs(this._x - boat._x) < 0.4 * boat._width)
      {
         boat.vr *= 3;
         boat.vy *= 3;
      }
   }
   else if(this.t > 3.141592653589793)
   {
      this.onEnterFrame = sink;
   }
}
function sink()
{
   this._y += water._y + 20 - this._y;
}
function delObj()
{
   if(objs[0]._x < -100)
   {
      _loc1_ = <MovieClip>(objs.unshift());
      _loc1_.removeMovieClip();
   }
}
function doShake()
{
   this._x += -6 + 12 * Math.random();
   if(this._x <= 520)
   {
      if(Math.random() < 0.3)
      {
         this.onEnterFrame = doDrop;
      }
   }
}
function doDrop()
{
   this._y += this.vy;
   this.vy += 0.9;
   if(this._y >= water._y)
   {
      doSplash(this._x, this._y);
      delete this.onEnterFrame;
   }
}
function doFall()
{
   this._y += this.vy;
   this.vy += gravity;
   this._x += this.vx;
   if(this._y >= downLimit)
   {
      this.removeMovieClip();
   }
}
function doSplash(x, y)
{
   var _loc2_ = undefined;
   for(var _loc3_ = 0; _loc3_ < 6; _loc3_++)
   {
      _loc2_ = this.attachMovie("Blob", "b" + objCount, objCount++);
      _loc2_._x = x - 10 + 20 * Math.random();
      _loc2_._y = y;
      _loc2_._rotation = 180 * Math.random();
      _loc2_._xscale = 60 + 30 * Math.random();
      _loc2_._yscale = 60 + 30 * Math.random();
      _loc2_.vx = (_loc2_._x - x) / 2;
      _loc2_.vy = -10 - 10 * Math.random();
      _loc2_.onEnterFrame = doFall;
   }
}
function crocSplash(x, y) /*: 5 4 3 */
{
   var _loc1_ = undefined;
   for(var _loc2_ = 0; _loc2_ < 8; _loc2_++)
   {
      _loc1_ = attachMovie("Blob", "b" + objCount, objCount++);
      _loc1_._x = x - 80 + 160 * Math.random();
      _loc1_._y = y;
      _loc1_._rotation = 180 * Math.random();
      _loc1_._xscale = 60 + 30 * Math.random();
      _loc1_._yscale = 60 + 30 * Math.random();
      _loc1_.vx = -3 + 6 * Math.random();
      _loc1_.vy = -4 - 4 * Math.random();
      _loc1_.onEnterFrame = doFall;
   }
}
function doWin()
{
   char.avatar.gotoAndPlay("cheer");
   shore._visible = true;
   shore.onEnterFrame = arrive;
}
function arrive()
{
   this._x -= vx;
   if(this._x - boat._x < 0.5 * boat._width)
   {
      delete this.onEnterFrame;
      delete myTop.onEnterFrame;
      delete myBot.onEnterFrame;
      delete bg.onEnterFrame;
      char.loadScene("Cerberus", 106, 1158);
   }
}
function doLose()
{
   _root.popup("Myth/lose.swf");
}
function mkBg()
{
   var _loc3_ = bg.attachMovie("bgVector", "art", 0);
   var _loc2_ = new flash.display.BitmapData(2750, 480, false);
   _loc2_.draw(_loc3_);
   _loc3_.removeMovieClip();
   var _loc1_ = bg.createEmptyMovieClip("clip1", 1);
   _loc1_._x = 0;
   _loc1_._y = 0;
   _loc1_.attachBitmap(_loc2_, 1);
   _loc1_ = bg.createEmptyMovieClip("clip2", 2);
   _loc1_._x = _loc2_.width;
   _loc1_._y = 0;
   _loc1_ = _loc1_.createEmptyMovieClip("flip", 1);
   _loc1_.attachBitmap(_loc2_, 1);
   _loc1_._xscale = -100;
   _loc1_._x = _loc1_._width;
   bg.rate = 0.5;
}
function mkFg()
{
   var _loc5_ = this.createEmptyMovieClip("myTop", 1000000);
   var _loc7_ = new flash.geom.Matrix();
   _loc7_.scale(0.8, 0.8);
   var _loc3_ = _loc5_.attachMovie("Top", "art", 1);
   _loc3_._xscale = _loc3_._yscale = 80;
   var _loc6_ = new flash.display.BitmapData(_loc3_._width, _loc3_._height, true, 16777215);
   _loc6_.draw(_loc3_, _loc7_);
   _loc3_.removeMovieClip();
   var _loc2_ = _loc5_.createEmptyMovieClip("clip1", 1);
   _loc2_.attachBitmap(_loc6_, 1);
   _loc2_._x = _loc2_._y = 0;
   _loc2_ = _loc5_.createEmptyMovieClip("clip2", 2);
   _loc2_.attachBitmap(_loc6_, 1);
   _loc2_._x = _loc2_._width;
   _loc2_._y = 0;
   var _loc4_ = this.createEmptyMovieClip("myBot", 1000001);
   _loc3_ = _loc4_.attachMovie("Bottom", "art", 1);
   _loc3_._xscale = _loc3_._yscale = 80;
   _loc6_ = new flash.display.BitmapData(_loc3_._width, _loc3_._height, true, 16777215);
   _loc6_.draw(_loc3_, _loc7_);
   _loc3_.removeMovieClip();
   _loc2_ = _loc4_.createEmptyMovieClip("clip1", 1);
   _loc2_.attachBitmap(_loc6_, 1);
   _loc2_._x = _loc2_._y = 0;
   _loc2_ = _loc4_.createEmptyMovieClip("clip2", 2);
   _loc2_.attachBitmap(_loc6_, 1);
   _loc2_._x = _loc2_._width;
   _loc2_._y = 0;
   _loc5_._x = _loc4_._x = 0;
   _loc4_._x = 0;
   _loc5_._y = -40;
   _loc4_._y = 480 - _loc2_._height;
   _loc5_.rate = _loc4_.rate = 1;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 16777215, 13421772, "squint", "prisoner4", "charon", 1, "charon", "charon", "charon", 1, "charon", 1, "charon");
   char1.avatar.nextFrame();
   char1.interaction = "none";
   delete char1.onRollOver;
   delete char1.onPress;
   delete char1.onRelease;
   char1.checkHits = true;
   _root.nextFrame();
}
baseGround = 600;
gravity = 1.5;
leftLimit = 0;
rightLimit = 640;
upLimit = 0;
downLimit = 480;
roomName = "River Styx";
roomNo = 278;
hasItems = false;
var MAX_Y = 480;
var DEG_PER_RAD = 57.29577951308232;
var objCount = 1;
var objs;
var ROCK = 0;
var SKULL = 1;
var CROC = 2;
var pattern = [ROCK, SKULL, CROC];
var index;
var round;
var nextObj;
var t = 0;
var vx = 8;
_root.loadSceneChars(1);
_root.navBar._visible = false;
