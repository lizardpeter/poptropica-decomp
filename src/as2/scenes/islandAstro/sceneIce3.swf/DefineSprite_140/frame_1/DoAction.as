function init()
{
   _root.iface.w2._visible = false;
   _root.iface._x = 0;
   _root.iface._y = 0;
}
function init2()
{
   onEnterFrame = moveShield;
   this.power = MAX_POWER;
   powerBar = _root.iface.attachMovie("PowerBar", "powerBar", 5445);
   powerBar._x = 10;
   powerBar._y = 10;
   powerBar.chargeBar._visible = false;
   rec_id = NO_ID;
   this.fireID = NO_ID;
   targets = new Array();
   targets[0] = boss.t0;
   targets[1] = boss.t1;
   targets[2] = boss.t2;
   bossAI = new IceBoss(boss, this);
   regenID = setInterval(this, "doRegen", 100);
}
function bossDied()
{
   if(shield._visible == false)
   {
      clearInterval(regenID);
   }
   shield._visible = false;
   firingOff();
   delete this.onEnterFrame;
}
function moveShield()
{
   if(char._x > 1240)
   {
      char._x = 1240;
   }
   else if(char._x < 5)
   {
      char._x = 5;
   }
   shield._x = char._x;
   shield._y = char._y - 50;
   if(bossAI.isAttacking() == true)
   {
      if(char.avatar.hit.hitTest(boss) == true)
      {
         bossAI.stopClaws();
         char.hitChar(-6, -15, -10);
         _root.showSound("ouch", char._x * scaleFactor, (char._y - 50) * scaleFactor, 2);
         if(shield._visible == true)
         {
            power = 0;
            hitShield();
         }
         else
         {
            this.charDied();
         }
      }
   }
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16770993, 15893790, "open", 1, 1, "blueKnight", "bald", "blueKnight", "blueKnight", "blueKnight", 1, 1, "blueKnight");
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function fireMissles()
{
   if(fireID == NO_ID)
   {
      fireID = setInterval(this, "doMissle", 600);
   }
}
function firingOn()
{
   if(fireID == NO_ID)
   {
      fireID = setInterval(this, "doFire", 1000);
   }
}
function firingOff()
{
   if(fireID != NO_ID)
   {
      clearInterval(fireID);
      fireID = NO_ID;
   }
}
function charDied()
{
   delete targets;
   if(this.regenID != NO_ID)
   {
      clearInterval(this.regenID);
      regenID = NO_ID;
   }
   this.shield._visible = false;
   delete this.onEnterFrame;
   regenID = setInterval(this, "doLose", 1000);
}
function doLose()
{
   clearInterval(regenID);
   bossAI.stopBoss();
   this.firingOff();
   _root.popup("astro_fail.swf");
}
function doFire()
{
   var _loc2_ = this.attachMovie("Snowball", "shot" + count, count++);
   setLoc(_loc2_, "gun");
   _loc2_.vx = 0;
   _loc2_.vy = 0;
   _loc2_.bounced = false;
   _loc2_.onEnterFrame = moveShot;
   makePuffs(_loc2_);
}
function setLoc(mc, loc)
{
   var _loc5_ = boss[loc]._x;
   var _loc4_ = boss[loc]._y;
   var _loc2_ = 0.017453292519943295 * boss._rotation;
   var _loc1_ = Math.sin(_loc2_);
   var _loc3_ = Math.cos(_loc2_);
   mc._x = _loc5_ * _loc3_ - _loc4_ * _loc1_ + boss._x;
   mc._y = _loc5_ * _loc1_ + _loc4_ * _loc3_ + boss._y;
}
function doMissle()
{
   var _loc2_ = this.attachMovie("Missle", "shot" + count, count++);
   setLoc(_loc2_, "gun");
   _loc2_._rotation = -150;
   _loc2_.vx = -0.5 * MISSLE_V;
   _loc2_.vy = 0.8660254037844386 * MISSLE_V;
   mkSparkles(_loc2_);
   _loc2_.onEnterFrame = mvMissle;
}
function mkSparkles(missle)
{
   var _loc2_ = missle._parent.attachMovie("Sparkle", "spk" + count, count++);
   _loc2_._x = missle._x + 6 * Math.random() - 3;
   _loc2_._y = missle._y + 6 * Math.random() - 3;
   _loc2_._alpha = 30 + 40 * Math.random();
   _loc2_._xscale = _loc2_._yscale = 20 + 40 * Math.random();
   _loc2_.vx = missle.vx;
   _loc2_.vy = missle.vy;
   _loc2_.onEnterFrame = function()
   {
      this.vx *= 0.8;
      this.vy *= 0.8;
      this._x += this.vx;
      this._y += this.vy;
      this._alpha -= 2;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
}
function mvMissle()
{
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > downLimit / scaleFactor)
   {
      this.removeMovieClip();
      return;
   }
   var _loc4_ = this._x - (shield._x + char.speed);
   var _loc3_ = this._y - (shield._y + char.vSpeed);
   var _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
   if(_loc5_ > 120)
   {
      mkSparkles(this);
   }
   else if(shield._visible == true)
   {
      doExplode(this);
      hitShield();
   }
   else if(this.hitTest(char.avatar.hit) == true)
   {
      doExplode(this);
      char.hitChar(-6, -10, -10);
      _root.showSound("ouch", char._x * scaleFactor, (char._y - 50) * scaleFactor, 2);
      charDied();
   }
}
function makePuffs(snow)
{
   function doPuff()
   {
      if(this.t++ > 10)
      {
         this.removeMovieClip();
      }
      else
      {
         this.vx *= 0.9;
         this.vy *= 0.9;
         this._xscale = this._yscale *= 0.8;
         this._x += this.vx;
         this._y += this.vy;
      }
   }
   var _loc2_ = undefined;
   for(var _loc3_ = 0; _loc3_ < 6; _loc3_++)
   {
      _loc2_ = this.attachMovie("Puff", "puff" + count, count++);
      _loc2_._x = snow._x;
      _loc2_._y = snow._y;
      _loc2_.t = 0;
      _loc2_.vx = 32 * Math.random() - 16;
      _loc2_.vy = 32 * Math.random() - 16;
      _loc2_.onEnterFrame = doPuff;
   }
}
function moveShot()
{
   this._rotation += 2;
   this._x += this.vx;
   this._y += this.vy;
   this.vy += gravity;
   if(this._y > 840)
   {
      makePuffs(this);
      this.removeMovieClip();
      return;
   }
   var _loc6_ = this._x - (shield._x + char.speed);
   var _loc5_ = this._y - (shield._y + char.vSpeed);
   var _loc7_ = Math.sqrt(_loc6_ * _loc6_ + _loc5_ * _loc5_);
   if(_loc7_ < 120)
   {
      if(shield._visible == true)
      {
         doBounce(this, _loc6_, _loc5_);
      }
      else if(this.hitTest(char.avatar.hit) == true)
      {
         doExplode(this);
         char.hitChar(-6, -10, -10);
         _root.showSound("ouch", char._x * scaleFactor, (char._y - 50) * scaleFactor, 2);
         charDied();
      }
   }
   else if(this.bounced == true && bossAI.canHit() == true)
   {
      _loc4_ = undefined;
      _loc3_ = 0;
      for(; _loc3_ < 3; _loc3_++)
      {
         _loc4_ = targets[_loc3_];
         if(_loc4_ == null)
         {
            continue;
            continue;
         }
         if(this.hitTest(_loc4_) == true)
         {
            delete this.onEnterFrame;
            bossAI.doHit();
            killTarget(_loc4_, _loc3_);
            doExplode(this);
            break;
         }
      }
   }
}
function doFrost()
{
   var _loc2_ = this.attachMovie("Frostball", "shot" + count, count++);
   _loc2_._x = boss._x + boss.gun._x;
   _loc2_._y = boss._y + boss.gun._y;
   _loc2_.vx = -2 * SHOT_V;
   _loc2_.vy = 0;
   _loc2_.onEnterFrame = moveBolt;
}
function moveBolt()
{
   this._x += this.vx;
   if(this._x < -this._width)
   {
      this.removeMovieClip();
   }
   else if(this.hitTest(char.avatar.hit) == true)
   {
      doExplode(this);
      char._x += this.vx;
      if(shield._visible == true)
      {
         doFreeze();
         hitShield();
      }
      else
      {
         char.hitChar(-6, -10, -10);
         _root.showSound("ouch", char._x * scaleFactor, (char._y - 50) * scaleFactor, 2);
         charDied();
      }
   }
}
function doBounce(mc, dx, dy)
{
   shield.play();
   mc.bounced = true;
   mc._x += dx * (110 - dist);
   mc._y += dy * (110 - dist);
   mc.vx = dx / 4;
   mc.vy = -40;
   hitShield();
}
function doRegen()
{
   power += 1.5;
   if(power >= 100)
   {
      power = 100;
      powerBar.chargeBar._visible = false;
      powerBar.bar._alpha = 100;
      this.shield._alpha = 100;
      this.shield._visible = true;
      clearInterval(regenID);
   }
   powerBar.bar._xscale = power;
}
function doFreeze()
{
   char.mouseFollow = false;
   var t = 0;
   var save = char.onEnterFrame;
   var glow = new flash.filters.GlowFilter(14090239, 0, 30, 30, 1.5, 1, true);
   var dalpha = 0.05;
   char.onEnterFrame = function()
   {
      this.avatar._rotation += -this.avatar._rotation / 4;
      this.avatar.stop();
      this.avatar.head.mouth.gotoAndStop("angry");
      this._x += Math.random() * 4 - 2;
      glow.alpha += dalpha;
      if(t == 80)
      {
         dalpha *= -1;
      }
      this.filters = [glow];
      if(++t > 100)
      {
         this.onEnterFrame = save;
         this.mouseFollow = true;
         this.filters = null;
      }
   };
}
function killTarget(t, i)
{
   t.nextFrame();
   targets.splice(i, 1);
}
function recover()
{
   clearInterval(rec_id);
   rec_id = NO_ID;
}
function hitShield() /*: 3 */
{
   if(rec_id != NO_ID)
   {
      return;
   }
   rec_id = setInterval(this, "recover", 500);
   power -= 20;
   if(power <= 30)
   {
      this.shield._alpha = 30;
   }
   else
   {
      this.shield._alpha = power;
   }
   if(power <= 0)
   {
      power = 0;
      powerBar.bar._alpha = 30;
      powerBar.chargeBar._visible = true;
      shield._visible = false;
      regenID = setInterval(this, "doRegen", 100);
   }
   powerBar.onEnterFrame = function()
   {
      var _loc2_ = power - this.bar._xscale;
      if(Math.abs(_loc2_) < 2)
      {
         delete this.onEnterFrame;
         this.bar._xscale = power;
      }
      this.bar._xscale += _loc2_ / 4;
   };
}
function doExplode(mc)
{
   delete mc.onEnterFrame;
   mc._visible = false;
   var _loc2_ = undefined;
   for(var _loc4_ = 0; _loc4_ < 20; _loc4_++)
   {
      _loc2_ = this.attachMovie("Ice", "ice" + count, count);
      count++;
      _loc2_._x = mc._x;
      _loc2_._y = mc._y;
      _loc2_._alpha = 70;
      _loc2_._xscale = _loc2_._yscale = 80 + 50 * Math.random();
      _loc2_._rotation = 180 * Math.random();
      _loc2_.vx = 10 * Math.random() - 5 + 0.25 * mc.vx;
      _loc2_.vy = 10 * Math.random() - 5 + mc.vy;
      _loc2_.onEnterFrame = expand;
   }
   mc.removeMovieClip();
}
function expand()
{
   this._x += this.vx;
   this._y += this.vy;
   this.vy += gravity;
   if(this._y >= 1000)
   {
      this.removeMovieClip();
   }
}
function doWin()
{
   char.avatar.completeEvent("beatIceBoss");
   _root.takeClick._visible = true;
   char1.Static = true;
   char1.isChar = true;
   char1.maxSpeed = 20;
   char1.clickClipTarget(winTarget);
   panChar = char1;
   winTarget.targetFunction = function()
   {
      _root.manualSay(char1, "The Princess is not here!\nTwo other knights set out to\nfind the princess. Perhaps\none of them has found her!");
      char1.sayFunction = function()
      {
         _root.manualSay(char1, "I will accompany you\non your quest!");
         char1.sayFunction = function()
         {
            char.loadScene("RocketIce", 530, 540);
         };
      };
   };
}
scaleFactor = 0.7;
baseGround = 960;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1280 * scaleFactor;
upLimit = 0;
downLimit = 900 * scaleFactor;
roomName = "Ice Planet 3";
roomNo = 14;
hasItems = false;
var MAX_POWER = 100;
var SHOT_V = 20;
var MISSLE_V = 30;
var DAMPEN = 0.9;
var NO_ID = -1;
var count = 10;
var powerBar;
var power;
var rec_id;
var regenID;
var fireID;
var targets;
var bossAI;
this._xscale = this._yscale = 100 * scaleFactor;
_root.navBar._visible = false;
_root.createEmptyMovieClip("iface", _root.navDepth - 100);
_root.iface.loadMovie("popups/astro_iface.swf");
var scaleMatrix = new flash.geom.Matrix();
scaleMatrix.scale(scaleFactor, scaleFactor);
var bgBitmap = new flash.display.BitmapData(rightLimit, downLimit, false, 4294967295.0);
bg.attachBitmap(bgBitmap, bg.getNextHighestDepth());
bgBitmap.draw(bgVector, scaleMatrix);
bgVector._visible = false;
bg._xscale = bg._yscale = 100 / scaleFactor;
var Chars = new Array();
numChars = 1;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
Chars.push(char);
for(i = 1; i <= numChars; i++)
{
   this["loader" + i] = new MovieClipLoader();
   this["loader" + i].loadClip("char.swf", this["char" + i]);
   Chars.push(this["char" + i]);
}
this.createEmptyMovieClip("loadCheck", 1);
loadCheck.onEnterFrame = function()
{
   if(Chars.length <= 0)
   {
      delete this.onEnterFrame;
      initChars();
      delete Chars;
      delete loader;
      removeMovieClip(loadCheck);
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
