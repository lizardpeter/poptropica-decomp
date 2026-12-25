function init()
{
   this._xscale = this._yscale = 100 * SCENE_SCALE;
   initRope();
   r.doStart();
   this.onMouseDown = doJump;
   initBg();
   initBoat();
   initBoss();
   initClouds();
   initRipples();
   _root.navBar._visible = false;
   char._xscale = 100;
}
function init2()
{
   char.action("readstart");
   boss.onEnterFrame = waitEnter;
   kite.onEnterFrame = doKite;
   boat.onEnterFrame = doMove;
   this.onEnterFrame = loop;
}
function initBg()
{
   var _loc2_ = new flash.geom.Matrix(SCENE_SCALE, 0, 0, SCENE_SCALE, 0, 0);
   var _loc1_ = new flash.display.BitmapData(640, 480, false, 0);
   _loc1_.draw(bgVector, _loc2_);
   bgVector._visible = false;
   bg.attachBitmap(_loc1_, 1, "always", true);
   bg._xscale = bg._yscale = 100 / SCENE_SCALE;
   delete bg.onPress;
   delete bg.onRelease;
   delete bg.onRollOver;
   delete bg.onRollOut;
}
function initBoss()
{
   var _loc3_ = new flash.geom.Matrix(SCENE_SCALE, 0, 0, SCENE_SCALE, 0, 0);
   var _loc2_ = new flash.display.BitmapData(boss.vec._width, boss.vec._height, true, 16777215);
   _loc2_.draw(boss.vec, _loc3_);
   var _loc1_ = boss.createEmptyMovieClip("bits", 1);
   _loc1_.attachBitmap(_loc2_, 1, null, true);
   _loc1_._xscale = _loc1_._yscale = 100 / SCENE_SCALE;
   _loc1_._x = boss.vec._x;
   _loc1_._y = boss.vec._y;
   boss.vec._visible = false;
   boss.inAir = false;
   boss.float = doFloat;
   boss.vx = 0;
   boss.vy = 0;
   boss._y = water._y;
   boss._x = -330;
   boss.basex = 40;
}
function initClouds()
{
   var _loc2_ = undefined;
   var _loc4_ = undefined;
   var _loc5_ = undefined;
   for(var _loc3_ = 1; _loc3_ <= 2; _loc3_++)
   {
      _loc2_ = this["c" + _loc3_];
      _loc4_ = _loc2_.attachMovie("Cloud" + _loc3_, "myCloud", 1);
      _loc5_ = new flash.display.BitmapData(_loc4_._width, _loc4_._height, true, 16777215);
      _loc5_.draw(_loc4_);
      _loc4_.removeMovieClip();
      _loc2_.attachBitmap(_loc5_, 1, null, true);
      _loc2_._x = -_loc2_._width + (rightLimit + _loc2_._width) * Math.random();
      _loc2_._y = Math.random() * (600 - _loc2_._height);
      _loc2_.vx = boatSpeed / 3 - 2 + 4 * Math.random();
      _loc2_.onEnterFrame = doCloud;
   }
}
function initRope()
{
   r.init(14, 400, 0, 0);
   r.x_accel = 0;
   r.y_accel = -1.5;
   var _loc1_ = r.top;
   _loc1_.x = boat._x;
   _loc1_.y = boat._y;
   _loc1_ = r.bot;
   kite._x = _loc1_.x;
   kite._y = _loc1_.y;
}
function loop()
{
   var _loc2_ = r.top;
   var _loc3_ = undefined;
   if(this._xmouse < boss._x)
   {
      _loc3_ = boss._x - _loc2_.x;
   }
   else if(this._xmouse > 1000)
   {
      _loc3_ = 1000 - _loc2_.x;
   }
   else
   {
      _loc3_ = this._xmouse - _loc2_.x;
   }
   _loc2_.vx = _loc3_ / 10;
}
function initRipples()
{
   ripples.topFront = ripples.ripple0;
   ripples.topBack = ripples.ripple1;
   ripples.botFront = ripples.ripple2;
   ripples.botBack = ripples.ripple3;
   ripples.onEnterFrame = doRipples;
}
function doJump()
{
   var _loc2_ = water._y + water.getHeight(boat._x);
   if(_loc2_ - boat._y > 26)
   {
      return;
   }
   var _loc1_ = r.top;
   _loc1_.vy -= 30;
   if(_loc1_.vy > -40)
   {
      _loc1_.vy = -40;
   }
   char.action("treadjump");
}
function waitEnter()
{
   if(++frame < GAME_TIME * 31)
   {
      return;
   }
   boss.vx = 10;
   doBoss();
   if(boss._x >= boss.basex)
   {
      boss._x = boss.basex;
      boss.vx = 0;
      boss.onEnterFrame = doBoss;
      char.charState = "listen";
      char.action("readstart");
      char1.sayFunction = function()
      {
         char1.sayFunction = startFire;
         _root.manualSay(char1, "Have a nice swim!");
      };
      _root.manualSay(char1, "You might as well give up.\nThe prize money is mine!");
   }
}
function doBoss()
{
   boss.vy *= 0.8;
   boss.float();
   boss._rotation = 0;
}
function doRope()
{
   var _loc1_ = r.top;
   omega -= boat._rotation / 50;
   omega *= 0.94;
   boat._rotation += omega;
   bars._x = _loc1_.x;
   bars._y = _loc1_.y;
   boat._x = _loc1_.x + BARS_DX;
   boat._y = _loc1_.y + BARS_DY;
   t += 0.1;
   r.x_accel = -1.5 + 1 * Math.sin(t);
   r.doRun();
}
function doMove()
{
   var _loc1_ = r.top;
   var _loc5_ = Math.cos(RAD_PER_DEG * boat._rotation);
   var _loc4_ = Math.sin(RAD_PER_DEG * boat._rotation);
   var _loc2_ = water.getInfo(_loc1_.x);
   var _loc3_ = water._y + _loc2_.y;
   if(boat._y > _loc3_)
   {
      omega = 4 * (-_loc4_ + _loc2_.dy * _loc5_);
      _loc1_.vy += 0.2 * (_loc3_ - boat._y);
      if(inAir == true)
      {
         if(_loc1_.vy > 8)
         {
            doSplash(boat._x, boat._y, _loc1_.vy);
            if(char.charState != "land")
            {
               char.charState = "land";
               char.action("land1");
            }
         }
         inAir = false;
      }
   }
   else
   {
      _loc1_.vy += gravity;
      inAir = true;
      if(boat._y < 200 && char.charState != "celebrate")
      {
         char.charState = "celebrate";
         char.action("celebrate");
      }
   }
   if(char.charState == null)
   {
      if(_loc1_.vy < -10)
      {
         char.charState = "jump2";
         char.action("jump2");
      }
      else if(_loc1_.vy > 10)
      {
         char.charState = "falling";
         char.action("falling");
      }
      else
      {
         char.charState = null;
         char.action("readstart");
      }
   }
}
function doKite()
{
   doRope();
   var _loc2_ = r.bot;
   this._x = _loc2_.x;
   this._y = _loc2_.y;
   var _loc3_ = r.getBotDir();
   this._rotation = DEG_PER_RAD * Math.atan2(_loc3_.dx, -_loc3_.dy) / 2;
}
function hitKite()
{
   kite.nextFrame();
   var _loc2_ = undefined;
   for(var _loc1_ = 0; _loc1_ < 3; _loc1_++)
   {
      _loc2_ = kite["f" + _loc1_];
      _loc2_.count = 0;
      _loc2_.filters = myBlur;
      _loc2_.onEnterFrame = doFire;
   }
   char.charState = "grief";
   char.action("grief");
   sinkChar();
}
function sinkChar()
{
   boss.vx = -10;
   frame = -1;
   delete this.onMouseDown;
   water.setGrow(0);
   this.onEnterFrame = doSlow;
}
function doSlow()
{
   boatSpeed *= 0.96;
   var _loc3_ = r.top;
   _loc3_.vx = (rightLimit / 2 - _loc3_.x) / 20;
   if(water.doScale(0.98) < 4 && boatSpeed < 2 && inAir == false)
   {
      delete boat.onEnterFrame;
      _loc2_ = this.createEmptyMovieClip("overlay", depth++);
      _loc2_._x = -10;
      _loc2_._y = water._y + 8;
      _loc2_.beginFill(water.color, 100);
      _loc2_.moveTo(0, 0);
      _loc2_.lineTo(1200, 0);
      _loc2_.lineTo(1200, 600);
      _loc2_.lineTo(0, 600);
      _loc2_.endFill();
      this.onEnterFrame = doSink;
   }
   if(r.y_accel < 0.6)
   {
      r.y_accel += 0.02;
   }
}
function doSink()
{
   if(boat._y - boat.myChar._height / 2 > water._y)
   {
      char.action("grief");
      delete boss.onEnterFrame;
      boss._visible = false;
      makeCopter();
      copter.ybase = copter._y;
      copter.onEnterFrame = doCopter;
      this.onEnterFrame = enterCopter;
   }
   else
   {
      _loc2_ = r.top;
      _loc2_.vx = 0;
      _loc2_.vy = 2;
   }
}
function startFire()
{
   var _loc1_ = boss.myChar;
   _loc1_.avatar.item.active_obj.launch = mkFlare;
   _loc1_.action("pointitem");
}
function mkFlare()
{
   var _loc1_ = game.createEmptyMovieClip("flare" + depth, depth++);
   _loc1_._x = boss._x + boss.myChar._x + 10;
   _loc1_._y = boss._y + boss.myChar._y - 50;
   _loc1_.vx = (kite._x - _loc1_._x) / 40;
   _loc1_.vy = (kite._y - 200 - _loc1_._y) / 40;
   _loc1_.onEnterFrame = doFlare;
}
function doFlare()
{
   var _loc4_ = kite._x - this._x;
   var _loc3_ = kite._y - 200 - this._y;
   this._x += this.vx + _loc4_ / 20;
   this._y += this.vy + _loc3_ / 20;
   this.vx *= 0.96;
   this.vy *= 0.96;
   if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < 125)
   {
      hitKite();
      this.removeMovieClip();
   }
   var _loc2_ = game.attachMovie("Flare", "f" + depth, depth++);
   _loc2_._x = this._x - 4 + 8 * Math.random();
   _loc2_._y = this._y - 4 + 8 * Math.random();
   this._xscale = 80 + 20 * Math.random();
   this._yscale = 80 + 20 * Math.random();
   _loc2_.vx = 2;
   _loc2_.vy = 0;
   _loc2_.onEnterFrame = flarePart;
   _loc2_ = game.attachMovie("Spark", "s" + depth, 1000 + depth++);
   _loc2_._x = this._x;
   _loc2_._y = this._y;
   _loc2_.vx = 2;
   _loc2_.vy = 0;
   _loc2_._alpha = 80;
   _loc2_.onEnterFrame = flarePart;
}
function flarePart()
{
   this.vy += 1;
   this._y += this.vy;
   this._x += this.vx;
   this._xscale++;
   this._yscale++;
   this._alpha -= 6;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function doFloat()
{
   var _loc5_ = Math.cos(RAD_PER_DEG * this._rotation);
   var _loc4_ = Math.sin(RAD_PER_DEG * this._rotation);
   var _loc2_ = water.getInfo(this._x);
   var _loc3_ = water._y + _loc2_.y;
   if(this._y > _loc3_)
   {
      omega += 1.5 * (-_loc4_ + _loc2_.dy * _loc5_);
      this.vy += 0.01 * (_loc3_ - this._y);
      if(this.inAir == true)
      {
         if(this.vy > 8)
         {
            doSplash(this._x, this._y, this.vy);
         }
         this.inAir = false;
      }
   }
   else
   {
      this.vy += gravity;
      this.vy *= 0.9;
      this.inAir = true;
   }
   this._x += this.vx;
   this._y += this.vy;
   omega -= this._rotation / 50;
   omega *= 0.9;
   this._rotation += omega;
}
function doSplash(x, y, force) /*: 7 6 5 4 */
{
   var _loc2_ = undefined;
   for(var _loc3_ = 0; _loc3_ < force / 2; _loc3_++)
   {
      _loc2_ = this.attachMovie("Drop", "dr" + depth, depth++);
      _loc2_._x = x - 10 + 20 * Math.random();
      _loc2_._y = y;
      _loc2_._xscale = 50 + 20 * Math.random();
      _loc2_._yscale = 50 + 20 * Math.random();
      _loc2_.vx = -10 + 20 * Math.random();
      _loc2_.vy = -1.5 * force * Math.random();
      _loc2_.gotoAndStop(Math.floor(Math.random() * _loc2_._totalframes) + 1);
      _loc2_.onEnterFrame = doFall;
   }
}
function doFall()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vy += gravity;
   this.vx *= 0.96;
   this.vy *= 0.96;
   if(this._y > downLimit)
   {
      this.removeMovieClip();
   }
}
function doRipples()
{
   var _loc2_ = boatSpeed / 4;
   var _loc4_ = 640 / SCENE_SCALE;
   var _loc3_ = undefined;
   this.topFront._x += _loc2_;
   this.topBack._x += _loc2_;
   if(this.topBack._x > _loc4_)
   {
      this.topBack._x = this.topFront._x - this.topBack._width + 2;
      _loc3_ = this.topFront;
      this.topFront = this.topBack;
      this.topBack = _loc3_;
   }
   _loc2_ = boatSpeed / 2;
   this.botFront._x += _loc2_;
   this.botBack._x += _loc2_;
   if(this.botBack._x > _loc4_)
   {
      this.botBack._x = this.botFront._x - this.botBack._width + 2;
      _loc3_ = this.botFront;
      this.botFront = this.botBack;
      this.botBack = _loc3_;
   }
}
function doCloud()
{
   this._x += this.vx;
   if(this._x > rightLimit)
   {
      this.vx = boatSpeed / 3 - 2 + 4 * Math.random();
      this._x = -this._width - 2000 * Math.random();
      this._y = Math.random() * (600 - this._height);
   }
}
function doFire()
{
   var _loc2_ = undefined;
   var _loc4_ = undefined;
   this._rotation = -kite._rotation / 2;
   for(var _loc3_ = 0; _loc3_ < 2; _loc3_++)
   {
      _loc4_ = Math.random();
      if(_loc4_ < 0.3)
      {
         _loc2_ = this.attachMovie("Flame", "f" + this.count, 5000 + this.count++);
         _loc2_._x = -2 + 4 * Math.random();
         _loc2_._y = -2 + 4 * Math.random();
         _loc2_.gotoAndStop(1);
         _loc2_.vy = -3;
         _loc2_._xscale = 40 + 20 * Math.random();
         _loc2_._yscale = 40 + 20 * Math.random();
      }
      else if(_loc4_ < 0.6)
      {
         _loc2_ = this.attachMovie("Flame", "f" + this.count, 1000 + this.count++);
         _loc2_.gotoAndStop(2);
         _loc2_._x = -2 + 4 * Math.random();
         _loc2_._y = -2 + 4 * Math.random();
         _loc2_.vy = -4;
         _loc2_._xscale = 70 + 30 * Math.random();
         _loc2_._yscale = 70 + 30 * Math.random();
      }
      else
      {
         _loc2_ = this.attachMovie("Flame", "f" + this.count, this.count++);
         _loc2_.gotoAndStop(3);
         _loc2_._x = -2 + 4 * Math.random();
         _loc2_._y = -2 + 4 * Math.random();
         _loc2_.vy = -6;
         _loc2_._xscale = 90 + 50 * Math.random();
         _loc2_._yscale = 90 + 50 * Math.random();
      }
      _loc2_._x = -8 + 8 * Math.random();
      _loc2_._y = 2 - 4 * Math.random();
      _loc2_.vx = -8 + 16 * Math.random();
      _loc2_.onEnterFrame = doFlame;
   }
}
function doFlame()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vx += -this._x / 4;
   this.vx *= 0.9;
   this._alpha -= 4;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char.isPlayer = false;
   h1 = char.avatar.hand1;
   h2 = char.avatar.hand2;
   char1.createNPC(100, 200, 0, 0, "specific", 0, null, 16506827, 13792656, "casual", "gretchen", "gretchen", "gretchen_glasses", "Gretchen", "gretchen", 1, 1, "gretchenGun", 1, 1);
   char1.avatar.nextFrame();
   char1.Static = true;
   char1._xscale = -100;
   _root.nextFrame();
}
function makeCopter()
{
   var _loc2_ = this.attachMovie("Copter", "copter", depth++);
   _loc2_._x = boat._x;
   _loc2_._y = boat._y - 1200;
   var _loc5_ = new flash.geom.Matrix(SCENE_SCALE, 0, 0, SCENE_SCALE, 0, 0);
   var _loc4_ = new flash.display.BitmapData(_loc2_.vec._width, _loc2_.vec._height, true, 16777215);
   _loc4_.draw(_loc2_.vec, _loc5_);
   var _loc3_ = _loc2_.createEmptyMovieClip("bits", 1);
   _loc3_.attachBitmap(_loc4_, 1, null, true);
   _loc3_._xscale = _loc3_._yscale = 100 / SCENE_SCALE;
   _loc3_._x = _loc2_.vec._x;
   _loc3_._y = _loc2_.vec._y;
   _loc2_.vec._visible = false;
   _loc3_.swapDepths(_loc2_.rotor);
}
function enterCopter()
{
   if(copter._y > (water._y - 500) / SCENE_SCALE)
   {
      _loc2_ = this.createEmptyMovieClip("fadeClip", ++depth);
      _loc2_.beginFill(0);
      _loc2_.moveTo(0, 0);
      _loc2_.lineTo(1400, 0);
      _loc2_.lineTo(1400, 1000);
      _loc2_.lineTo(0, 1000);
      _loc2_.lineTo(0, 0);
      _loc2_.endFill();
      _loc2_.onEnterFrame = fadeOut;
      _loc2_._alpha = 0;
      delete this.onEnterFrame;
   }
   else
   {
      p.vy = 4;
      copter.ybase += 4;
   }
}
function fadeOut()
{
   this._alpha += 2;
   if(this._alpha < 96)
   {
      return;
   }
   delete this.onEnterFrame;
   delete boss.onEnterFrame;
   delete water.onEnterFrame;
   delete boat.onEnterFrame;
   char.loadScene("MansionBedroom");
}
function doCopter()
{
   t += 0.05;
   copter._y = copter.ybase + 6 * Math.sin(t);
   copter._rotation = 4 * Math.sin(t / 2);
}
baseGround = 960;
leftLimit = 0;
rightLimit = 1280;
upLimit = 0;
downLimit = 960;
roomName = "Surfing";
roomNo = 0;
var SCENE_SCALE = 0.6;
var GAME_TIME = 20;
var DEG_PER_RAD = 57.29577951308232;
var RAD_PER_DEG = 0.017453292519943295;
var BARS_DX = 28;
var BARS_DY = 57;
var V_WATER = 20;
var MAX_JUMP = 40;
var t = 0;
var frame = 0;
var gravity = 1.5;
var boatSpeed = 9;
var angle = 0;
var omega = 0;
var depth = 0;
var game = this;
water.init(-20, rightLimit + 20, 6, V_WATER);
var char = boat.myChar;
var h1 = char.avatar.hand1;
var h2 = char.avatar.hand2;
this.char1 = boss.myChar;
kite.stop();
_root.loadSceneChars(1);
var myBlur = [new flash.filters.BlurFilter(10, 10, 2)];
