function init()
{
   this._xscale = this._yscale = 100 * scaleFactor;
   delete char.onEnterFrame;
   delete char1.onEnterFrame;
   delete bg.onPress;
   delete bg.onRelease;
   bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   initPuffs();
   wait_id = -1;
   hurt_id = -1;
   this.panChar = cloud;
   char.avatar.gotoAndStop("stand");
   initGlows();
}
function init2() /*: 4 */
{
   this.gustDone = zeusDone;
   char.avatar.hairFrame = "hades";
   char.avatar.itemFrame = "poseidon";
   char.avatar.setParts();
   char._x = 0;
   char._y = 60;
   round = 0;
   zeus.isObject = true;
   zeus.coordinates = {x: 0, y: 0};
   zeus.talkHeight = 50;
   zeus.init();
   cloud.init();
   doRound();
   zeusDone();
   lb._alpha = 0;
   pBolts = new Array();
   this.onEnterFrame = doUpdate;
   this.onMouseDown = doShoot;
}
function doUpdate()
{
   if(++t % 62 == 0)
   {
      if(activeClouds <= 20)
      {
         genPuff();
         activeClouds++;
      }
   }
   if(pBolts.length > 0)
   {
      doBolts();
   }
   lb._x = zeus._x - lb._width / 2;
   lb._y = zeus._y + zeus._height / 2;
   zfunc();
}
function doRound()
{
   index = 0;
   if(round == 0)
   {
      pattern = [MOVE, WIND, BOLT, MOVE];
   }
   else if(round == 1)
   {
      pattern = [ORBS, MOVE, BOLT, MOVE, WIND, MOVE];
   }
   else if(round == 2)
   {
      pattern = [CHARGE, MOVE, ORBS, MOVE, BOLT, MOVE];
   }
   else if(round == 3)
   {
      pattern = [CHARGE, MOVE, ORBS, MOVE];
   }
   else
   {
      doWin();
   }
}
function doHit(numPuffs)
{
   char.hurting = true;
   char.avatar.gotoAndPlay("hurt");
   if(hurt_id == -1)
   {
      if(cloud.killPuffs(numPuffs, fadeOut) <= 0)
      {
         hurt_id = -2;
         doLose();
      }
      else
      {
         hurt_id = setInterval(this, "doRevive", 900);
      }
   }
}
function zCharging()
{
   if(char.hurting == false && char.hitTest(zeus) == true)
   {
      cloud.vx += zeus.vx / 6;
      cloud.vy += zeus.vy / 6;
      doHit(3);
   }
}
function zGust()
{
   if(gust.testHit(cloud) == true)
   {
      cloud.vx = 2 * gust.vx * Math.cos(gust.angle);
      cloud.vy = 2 * gust.vx * Math.sin(gust.angle);
      doHit(1);
      if(wait_id == -1)
      {
         cloud.control = false;
         wait_id = setInterval(this, "doControl", 500);
      }
   }
}
function zWait()
{
   if(--zTime == 0)
   {
      zfunc = null;
      zeus.vulnerable = true;
      char1.unElectrify();
      zeusDone();
   }
}
function zeusDone()
{
   curState = pattern[index];
   index = (index + 1) % pattern.length;
   char1.avatar.gotoAndPlay("soar");
   char1.avatar.meanEyes();
   if(cloud._x > zeus._x)
   {
      zeus._xscale = -100;
   }
   else
   {
      zeus._xscale = 100;
   }
   if(curState == MOVE)
   {
      zeus.flyRandom(leftLimit, rightLimit, upLimit, downLimit);
   }
   else if(curState == WIND)
   {
      gust = makeGust();
      zeus.doFloat();
      zfunc = zGust;
   }
   else if(curState == BOLT)
   {
      shockBurst(zeus._x, zeus._y);
      zTime = 70;
      zfunc = zWait;
   }
   else if(curState == ORBS)
   {
      zTime = 0;
      zeus.doFloat();
      this.numOrbs = 6;
      zfunc = zEnergize;
   }
   else if(curState == CHARGE)
   {
      zfunc = zEnergize;
   }
}
function zEnergize()
{
   if(zeus.vulnerable == true)
   {
      zeus._alpha -= 2;
      if(zeus._alpha <= 30)
      {
         zeus.vulnerable = false;
         char1.electrify(16777215);
         char1.avatar.gotoAndPlay("soar");
         char1.avatar.meanEyes();
      }
   }
   else
   {
      zeus._alpha += 2;
      if(zeus._alpha >= 100)
      {
         if(curState == ORBS)
         {
            zfunc = zOrbs;
         }
         else if(curState == CHARGE)
         {
            zeus.chargeTo(cloud._x, cloud._y);
            zfunc = zCharging;
         }
      }
   }
}
function zOrbs()
{
   zTime += 0.08;
   if(zTime > 1.0471975511965976)
   {
      zTime -= 1.0471975511965976;
      makeOrb();
      numOrbs--;
      if(numOrbs <= 0)
      {
         zTime = 200;
         zfunc = zWait;
      }
   }
}
function doOrbit()
{
   this.t += 0.08;
   this._x = zeus._x + 140 * Math.sin(this.t);
   this._y = zeus._y - 140 * Math.cos(this.t);
   if(this.t >= 12.566370614359172)
   {
      this.t = 0;
      this.onEnterFrame = doHoming;
   }
}
function doRevive()
{
   clearInterval(hurt_id);
   hurt_id = -1;
   char.avatar.gotoAndPlay("stand");
   char.hurting = false;
}
function doControl()
{
   if(wait_id != -1)
   {
      clearInterval(wait_id);
   }
   wait_id = -1;
   cloud.control = true;
}
function shockBurst(x, y) /*: 6 5 4 */
{
   var _loc2_ = 0;
   var _loc1_ = undefined;
   for(var _loc3_ = 0; _loc3_ < 12; _loc3_++)
   {
      _loc1_ = makeBolt(x + 100 * Math.cos(_loc2_), y + 100 * Math.sin(_loc2_));
      _loc1_.vx = 20 * (_loc1_._x - x) / 100;
      _loc1_.vy = 20 * (_loc1_._y - y) / 100;
      _loc1_._rotation = _loc2_ * DEG_PER_RAD;
      _loc1_.onEnterFrame = boltMove;
      _loc2_ += 0.5235987755982988;
   }
}
function makeGust()
{
   var _loc2_ = this.attachMovie("Gust", "g" + objCount, objCount++);
   _loc2_._x = zeus._x;
   _loc2_._y = zeus._y;
   var _loc3_ = Math.atan2(cloud._y - _loc2_._y, cloud._x - _loc2_._x);
   _loc2_.angle = _loc3_;
   _loc2_._rotation = DEG_PER_RAD * _loc3_;
   _loc2_.doStart(30);
   return _loc2_;
}
function genPuff()
{
   var _loc2_ = makePuff(this, "p" + objCount, objCount++);
   _loc2_._x = sizeGuide._width * Math.random();
   _loc2_._y = sizeGuide._height * Math.random();
   if(_loc2_._x < sizeGuide._width / 2)
   {
      _loc2_.vx = 2 + 2 * Math.random();
   }
   else
   {
      _loc2_.vx = -2 - 2 * Math.random();
   }
   _loc2_.vy = -4 + 8 * Math.random();
   _loc2_._alpha = 0;
   _loc2_.onEnterFrame = fadeIn;
}
function float()
{
   this._x += this.vx;
   this._y += this.vy;
   if(this._x - this._width > sizeGuide._width || this._x + this._width < 0)
   {
      this.removeMovieClip();
      activeClouds--;
   }
   else
   {
      _loc4_ = cloud._x - (this._x + this._width / 2);
      _loc3_ = cloud._y + 60 - (this._y + this._height / 2);
      if(Math.abs(_loc4_) <= 40 && Math.abs(_loc3_) <= 10)
      {
         cloud.addPuff(this);
         this.removeMovieClip();
         activeClouds--;
      }
      else
      {
         _loc2_ = _loc4_ * _loc4_ + _loc3_ * _loc3_;
         if(_loc2_ > 200000 || _loc2_ < 100)
         {
            return;
         }
         _loc2_ = 200 / _loc2_;
         this.vx += _loc4_ * _loc2_;
         this.vy += _loc3_ * _loc2_;
         this.vx *= 0.9;
         this.vy *= 0.9;
      }
   }
}
function doShoot()
{
   cloud.char.avatar.gotoAndPlay("throw");
   var _loc2_ = makeBolt(cloud._x + cloud.char._x, cloud._y + cloud.char._y - 60, 0);
   var _loc4_ = this._xmouse - _loc2_._x;
   var _loc3_ = this._ymouse - _loc2_._y;
   var _loc6_ = Math.atan2(_loc3_, _loc4_);
   _loc2_._rotation = DEG_PER_RAD * _loc6_;
   var _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
   _loc2_.vx = 50 * _loc4_ / _loc5_;
   _loc2_.vy = 50 * _loc3_ / _loc5_;
   pBolts.push(_loc2_);
}
function makeBolt(x, y) /*: 5 4 3 */
{
   var _loc2_ = this.attachMovie("Bolt", "b" + objCount, objCount++);
   _loc2_._alpha = 70;
   _loc2_._x = x;
   _loc2_._y = y;
   return _loc2_;
}
function boltMove()
{
   this._x += this.vx;
   this._y += this.vy;
   if(this._x < -100 || this._x > 2700 || this._y < -100 || this._y > 1600)
   {
      this.removeMovieClip();
   }
   else if(char.hurting == false && char.hitTest(this) == true)
   {
      doSparks(this._x, this._y);
      doHit(1);
   }
}
function doBolts()
{
   var _loc1_ = undefined;
   var _loc4_ = undefined;
   var _loc3_ = undefined;
   for(var _loc2_ = pBolts.length - 1; _loc2_ >= 0; _loc2_--)
   {
      _loc1_ = pBolts[_loc2_];
      _loc1_._x += _loc1_.vx;
      _loc1_._y += _loc1_.vy;
      if(_loc1_._x < -100 || _loc1_._x > 2700 || _loc1_._y < -100 || _loc1_._y > 1600)
      {
         mySplice(pBolts, _loc2_);
         _loc1_.removeMovieClip();
      }
      _loc4_ = _loc1_._x - zeus._x;
      _loc3_ = _loc1_._y - zeus._y;
      if(_loc4_ * _loc4_ + _loc3_ * _loc3_ < 10000)
      {
         mySplice(pBolts, _loc2_);
         if(zeus.vulnerable == true)
         {
            hitZeus();
            _loc1_.removeMovieClip();
         }
         else
         {
            _loc1_.vx *= -1;
            _loc1_.vy *= -1;
            _loc1_.onEnterFrame = boltMove;
         }
      }
   }
}
function hitZeus()
{
   life--;
   lb.bar._xscale = life;
   lb.onEnterFrame = lifeIn;
   zeus.doShock();
   if(life % 25 == 0)
   {
      round++;
      doRound();
   }
}
function fadeOut()
{
   this._alpha -= 2;
   this._x += this.vx;
   this._y += this.vy;
   if(this._alpha <= 0)
   {
      this.removeMovieClip();
   }
}
function fadeIn()
{
   this._alpha += 6;
   if(this._alpha >= 100)
   {
      this.onEnterFrame = float;
   }
}
function doLose()
{
   delete this.onEnterFrame;
   delete this.onMouseDown;
   delete zeus.onEnterFrame;
   delete cloud.onEnterFrame;
   for(var _loc2_ = pBolts.length - 1; _loc2_ >= 0; _loc2_--)
   {
      pBolts[_loc2_].removeMovieClip();
   }
   delete pBolts;
   this.onEnterFrame = dropChar;
}
function dropChar()
{
   cloud._x += cloud.vx;
   cloud.vx *= 0.9;
   cloud._y += cloud.vy;
   cloud.vy += gravity;
   if(cloud._y - 200 > downLimit / scaleFactor)
   {
      delete this.onEnterFrame;
      _root.popup("Myth/lose_zeus.swf");
   }
}
function doWin()
{
   delete this.onEnterFrame;
   delete zeus.onEnterFrame;
   delete this.onMouseDown;
   for(var _loc3_ = pBolts.length - 1; _loc3_ >= 0; _loc3_--)
   {
      pBolts[_loc3_].removeMovieClip();
   }
   delete pBolts;
   cloud.control = false;
   cloud.vx = cloud.vy = 0;
   zeus.unElectrify();
   zeus._alpha = 100;
   zeus.doFloat();
   this.panChar = zeus;
   zeus.sayFunction = talkDone;
   _root.manualSay(zeus, "I give up! I give up!!!\nTake your items back.\nI promise I'll be good.");
}
function talkDone()
{
   t = 0;
   round = 0;
   panChar = cloud;
   _root.camera.scene.onEnterFrame = giveItems;
}
function giveItems()
{
   if(++t < 31)
   {
      return;
   }
   t = 0;
   round++;
   if(round > 5)
   {
      if(round > 6)
      {
         gameDone();
      }
      return;
   }
   var _loc2_ = this.attachMovie("MagicItem", "m" + objCount, objCount++);
   _loc2_.gotoAndStop(round);
   _loc2_._x = cloud._x - 100 + 200 * Math.random();
   _loc2_._y = cloud._y - 200;
   _loc2_._xscale = _loc2_._yscale = 0;
   _loc2_.onEnterFrame = growIn;
}
function growIn()
{
   this._xscale = this._yscale += 6;
   if(this._yscale >= 100)
   {
      this._xscale = this._yscale = 100;
      this.onEnterFrame = giveChar;
   }
}
function giveChar()
{
   this._x += (cloud._x - this._x) / 4;
   this._y += (cloud._y + 40 - this._y) / 4;
   this._xscale = this._yscale -= 8;
   if(this._xscale <= 0)
   {
      this.removeMovieClip();
   }
}
function gameDone()
{
   char.avatar.completeEvent("myth_beatZeus");
   char.loadScene("MountOlympus2");
}
function doHoming()
{
   this.t += 1;
   if(this.t > 60)
   {
      this.onEnterFrame = doFly;
   }
   var _loc4_ = cloud._x - this._x;
   var _loc3_ = cloud._y - this._y;
   var _loc2_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
   if(_loc2_ <= 40)
   {
      doHit(1);
      doSparks(this._x, this._y);
      this.removeMovieClip();
      return;
   }
   _loc2_ = 3 / _loc2_;
   this.vx = 0.94 * (this.vx + _loc2_ * _loc4_);
   this.vy = 0.94 * (this.vy + _loc2_ * _loc3_);
   this._x += this.vx;
   this._y += this.vy;
}
function doFly()
{
   var _loc3_ = cloud._x - this._x;
   var _loc2_ = cloud._y - this._y;
   if(this._x < 0 || this._x > 2700 || this._y > 1600 || this._y < 0)
   {
      this.removeMovieClip();
   }
   else if(_loc3_ * _loc3_ + _loc2_ * _loc2_ <= 1600)
   {
      doHit(1);
      this.removeMovieClip();
      return;
   }
   this._x += this.vx;
   this._y += this.vy;
}
function makeOrb()
{
   var _loc2_ = this.attachMovie("Orb", "orb" + objCount, objCount++);
   electrify(_loc2_);
   _loc2_.vx = 0;
   _loc2_.vy = 0;
   _loc2_.t = 0;
   _loc2_.onEnterFrame = doOrbit;
   return _loc2_;
}
function initPuffs()
{
   var _loc2_ = this.attachMovie("Puff", "p" + objCount, objCount);
   puff_bm = new flash.display.BitmapData(_loc2_._width, _loc2_._height, true, 16777215);
   puff_bm.draw(_loc2_);
   _loc2_.removeMovieClip();
}
function makePuff(clip, str, depth)
{
   var _loc1_ = clip.createEmptyMovieClip(str, depth);
   _loc1_.attachBitmap(puff_bm, 1);
   _loc1_._alpha = 60;
   _loc1_._xscale = 120 + 40 * Math.random();
   _loc1_._yscale = 120 + 20 * Math.random();
   return _loc1_;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 16777215, "squint", "shadyCop", "zeus", 1, "zeus", "zeus", "zeus", "zeus", "zeus", "zeus", "zeus");
   char._xscale = char._yscale = char.charScale = char1._xscale = char1._yscale = char1.charScale = 170;
   char1.avatar.nextFrame();
   char1._y += char1._height / 2;
   char.isPlayer = char1.isPlayer = false;
   _root.nextFrame();
}
function initGlows()
{
   var _loc4_ = new flash.filters.GlowFilter(16777215, 1, 100, 100, 1, 1, true);
   var _loc3_ = new flash.filters.GlowFilter(16777215, 1, 20, 20, 1, 1);
   var _loc2_ = new flash.filters.GlowFilter(16777215, 1, 8, 8, 1, 1, true);
   this.glows = [_loc4_, _loc2_, _loc3_];
}
function doSparks(x, y) /*: 6 5 4 */
{
   var _loc2_ = undefined;
   for(var _loc3_ = 0; _loc3_ < 5; _loc3_++)
   {
      _loc2_ = this.attachMovie("Spark", "s" + objCount, objCount++);
      _loc2_._x = x;
      _loc2_._y = y;
      _loc2_._rotation = 360 * Math.random();
      _loc2_.vx = -8 + 16 * Math.random();
      _loc2_.vy = -8 + 16 * Math.random();
      _loc2_.onEnterFrame = shrink;
   }
}
function shrink()
{
   this._x += this.vx;
   this._y += this.vy;
   this._xscale = this._yscale -= 4;
   if(this._xscale <= 10)
   {
      this.removeMovieClip();
   }
}
function electrify(mc) /*: 3 0 */
{
   function fspark()
   {
      this._alpha -= 10;
      if(this._alpha <= 0)
      {
         sparks.cur--;
         delete this.onEnterFrame;
         this.removeMovieClip();
      }
   }
   mc.filters = this.glows;
   var sparks = mc.createEmptyMovieClip("sparks", 1);
   sparks.count = 0;
   sparks.cur = 0;
   sparks.onEnterFrame = function()
   {
      if(this.cur > 3)
      {
         return;
      }
      this.count++;
      this.cur++;
      spark = this.createEmptyMovieClip("spark" + this.count, this.count);
      spark.nextX = mc._width * (Math.random() - 0.5);
      spark.nextY = mc._height * (Math.random() - 0.5);
      spark.lineStyle(1, 16777215);
      spark.moveTo(spark.nextX, spark.nextY);
      for(var _loc2_ = 1; _loc2_ <= 2; _loc2_++)
      {
         spark.nextX += Math.random() * 24 - 12;
         spark.nextY += Math.random() * 24 - 12;
         spark.lineTo(spark.nextX, spark.nextY);
      }
      spark.onEnterFrame = fspark;
   };
}
function lifeIn()
{
   this._alpha += 12;
   if(this._alpha >= 100)
   {
      this.t = 0;
      this.onEnterFrame = lifeWait;
   }
}
function lifeOut()
{
   this._alpha -= 4;
   if(this._alpha <= 0)
   {
      delete this.onEnterFrame;
   }
}
function lifeWait()
{
   if(++this.t > 16)
   {
      this.onEnterFrame = lifeOut;
   }
}
function mySplice(a, i)
{
   a[i] = a[a.length - 1];
   a.length -= 1;
}
function doBitmap(art, dest, scale, trans) /*: 7 5 2 1 6 */
{
   var _loc3_ = new flash.geom.Matrix(1, 0, 0, 1, 0, 0);
   _loc3_.scale(scale, scale);
   var _loc4_ = new flash.display.BitmapData(rightLimit + leftLimit, upLimit + downLimit, trans, 16777215);
   _loc4_.draw(art, _loc3_);
   dest.attachBitmap(_loc4_, 1);
   art._visible = false;
   dest._xscale = dest._yscale = 100 / scale;
   dest._x = -leftLimit / scale;
   dest._y = -upLimit / scale;
}
var useScalePan = true;
var scaleFactor = 0.6;
baseGround = 1340;
gravity = 1.5;
leftLimit = 0;
rightLimit = Math.round(sizeGuide._width) * scaleFactor;
upLimit = 0;
downLimit = Math.round(sizeGuide._height) * scaleFactor;
sizeGuide._visible = false;
roomName = "Mount Olympus 3";
roomNo = 286;
hasItems = false;
var MOVE = 0;
var WIND = 1;
var BOLT = 2;
var ORBS = 3;
var CHARGE = 4;
var pattern;
var DEG_PER_RAD = 57.29577951308232;
this.char = cloud.char;
this.char1 = zeus.myChar;
_root.navBar._visible = false;
doBitmap(bgVector, bg, scaleFactor, true);
doBitmap(bdVector, bd, scaleFactor * _root.bdScale, false);
_root.loadSceneChars(1);
var objCount = 1;
var activeClouds = 0;
var wait_id;
var hurt_id;
var puff_bm;
var pBolts;
var zfunc;
var zTime;
var t = 0;
var gust;
var round;
var index;
var curState;
var life = 100;
