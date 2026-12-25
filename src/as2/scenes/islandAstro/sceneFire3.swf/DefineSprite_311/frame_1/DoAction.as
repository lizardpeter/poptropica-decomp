function init()
{
}
function init2()
{
   bossAI = new FireBoss(dragon, this);
   dragon.lever.onRollOver = _root.useArrow;
   dragon.lever.onRelease = function()
   {
      char.clickClipTarget(dragon);
   };
   dragon.targetFunction = function()
   {
      bossAI.pullLever();
   };
   var me = this;
   _root.iface.w2.onRelease = function()
   {
      me.makeArrow();
   };
   _root.iface.clickMap.onRelease = function()
   {
      this._visible = false;
      me.fireArrow();
   };
   _root.iface.clickMap.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   platform.onEnterFrame = function()
   {
      this._x = dragon._x + dragon.base._x;
      this._y = dragon._y + dragon.base._y;
      this.speed = dragon.vx;
   };
   invincible = false;
   objCount = OBJ_DEPTH;
   fireCount = FIRE_DEPTH;
   this.heat = 0;
   heatBar = _root.iface.attachMovie("HeatBar", "heatBar", BAR_DEPTH);
   heatBar._x = 620 - heatBar._width;
   heatBar._y = 15;
   heatBar.bar._xscale = 0;
   heatBar.onEnterFrame = function()
   {
      this.bar._xscale += (heat - this.bar._xscale) / 4;
   };
   panID = -1;
   shakeID = -1;
   heatID = setInterval(this, "raiseTemp", 1000);
   orb._visible = false;
   this.rockLocs = 0;
   this.onEnterFrame = doUpdate;
}
function doPull()
{
   var _loc2_ = this.createEmptyMovieClip("tempPan", objCount);
   objCount++;
   _loc2_._x = dragon._x + dragon.body._x + dragon.body.jaw._x;
   _loc2_._y = dragon._y + dragon.body._y + dragon.body.jaw._y;
   this.doPan(_loc2_);
}
function cantPull()
{
   _root.manualSay(char, "The lever is already turned.");
}
function raiseTemp()
{
   this.heat += 0.5;
   if(heat >= 100)
   {
      heat = 100;
      this.doLose();
   }
}
function fireArrow()
{
   var _loc4_ = 0.017453292519943295 * iceArrow._rotation;
   var ax = 1.5 * Math.sin(_loc4_);
   var ay = -1.5 * Math.cos(_loc4_);
   this.panChar = iceArrow;
   var i = 0;
   iceArrow.vx = 0;
   iceArrow.vy = 0;
   iceArrow.onEnterFrame = function()
   {
      this.vx += ax;
      this.vy += ay;
      this._x += this.vx;
      this._y += this.vy;
      i++;
      var _loc3_ = this._parent.attachMovie("Sparkle", "spk" + i, i);
      _loc3_._x = this._x + 3 * Math.random() - 1.5;
      _loc3_._y = this._y + 3 * Math.random() - 1.5;
      _loc3_._alpha = 30 + 40 * Math.random();
      _loc3_._xscale = _loc3_._yscale = 20 + 40 * Math.random();
      _loc3_.vx = this.vx;
      _loc3_.vy = this.vy;
      _loc3_.onEnterFrame = function()
      {
         this.vx *= 0.9;
         this.vy *= 0.9;
         this._x += this.vx;
         this._y += this.vy;
         this._alpha--;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
      if(dragon.hitTest(this._x + _parent._x + com.poptropica.models.PopModelConst.__get__gameplayX(), this._y + _parent._y + com.poptropica.models.PopModelConst.__get__gameplayY(), true) == true)
      {
         delete this.onEnterFrame;
         if(bossAI.isHittable() == true)
         {
            if(dragon.spout.hitTest(this) == true)
            {
               bossAI.doHit();
            }
            explode(this._x, this._y);
         }
         else if(dragon.body.mouthHeat.hitTest(this) == true)
         {
            immolate(this._x, this._y);
         }
         else
         {
            explode(this._x, this._y);
         }
         if(panID == -1)
         {
            this._parent.panChar = this._parent.char;
         }
         this.removeMovieClip();
      }
      else if(this._x < leftLimit || this._x > rightLimit || this._y > downLimit || this._y < upLimit)
      {
         if(panID == -1)
         {
            this._parent.panChar = this._parent.char;
         }
         this.removeMovieClip();
      }
   };
}
function resetPan()
{
   clearInterval(panID);
   panID = -1;
   this.panChar = this.char;
   if(this.tempPan != null)
   {
      this.tempPan.removeMovieClip();
   }
   _root.takeClick._visible = false;
}
function doPan(mc)
{
   this.panChar = mc;
   panID = setInterval(this, "resetPan", 1000);
   _root.takeClick._visible = true;
}
function fireHorn() /*: 10 */
{
   function doLeave()
   {
      this.vy -= this.vy / 8;
      this.vx *= 1.1;
      this._rotation = 57.29577951308232 * Math.atan(this.vx, -this.vy);
      this._x += this.vx;
      this._y += this.vy;
      if(this.hitTest(char.avatar.hit) == true)
      {
         doCharHit("ouch", 10);
      }
      else if(this._x > rightLimit || this._x < leftLimit)
      {
         this.removeMovieClip();
      }
      makeSmoke(this._x, this._y);
      makeSmoke(this._x, this._y);
   }
   var _loc2_ = this.attachMovie("Horn", "horn" + fireCount, fireCount);
   fireCount++;
   _loc2_._x = dragon._x + dragon.body._x + dragon.body.horn._x;
   _loc2_._y = dragon._y + dragon.body._y + dragon.body.horn._y;
   dragon.body.horn._visible = false;
   _loc2_.vx = 2;
   _loc2_.vy = -10;
   _loc2_.t = 0;
   var maxA = 2;
   this.doPan(_loc2_);
   bossAI.growHorn();
   _loc2_.onEnterFrame = function()
   {
      var _loc6_ = char._x - this._x;
      var _loc5_ = char._y - this._y;
      var _loc2_ = this._rotation * 0.017453292519943295;
      var _loc4_ = 61.2 * Math.sin(_loc2_);
      var _loc3_ = -61.2 * Math.cos(_loc2_);
      if(_loc3_ * _loc6_ > _loc5_ * _loc4_)
      {
         this._rotation -= 4;
      }
      else
      {
         this._rotation += 4;
      }
      _loc2_ = this._rotation * 0.017453292519943295;
      var _loc8_ = maxA * Math.sin(_loc2_);
      var _loc7_ = -maxA * Math.cos(_loc2_);
      this.vx = 0.9 * (this.vx + _loc8_);
      this.vy = 0.9 * (this.vy + _loc7_);
      this._x += this.vx;
      this._y += this.vy;
      makeSmoke(this._x, this._y);
      makeSmoke(this._x, this._y);
      if(this.hitTest(char.avatar.hit) == true)
      {
         this.t += 100;
         doCharHit("ouch", 10);
      }
      else if(this._x > rightLimit || this._x < leftLimit)
      {
         this.removeMovieClip();
      }
      if(++this.t > 300)
      {
         this.onEnterFrame = doLeave;
      }
   };
}
function doOrb(orbx, orby)
{
   orb._x = orbx;
   orb._y = orby;
   orb._visible = true;
   orb.vy = 0;
   orb.onEnterFrame = function()
   {
      this._y += this.vy;
      this.vy += gravity / 2;
      if(this.hitTest(char.hit) == true)
      {
         doCharHit("Pow", 0, -8);
      }
      if(this._y + this._height / 2 > baseGround)
      {
         this.vy *= -1;
         this._y = baseGround - this._height / 2;
      }
      else if(this.vy <= 0 && Math.abs(this._y - orby) < 4)
      {
         delete this.onEnterFrame;
         this._visible = false;
         bossAI.orbDone();
      }
   };
}
function makeSmoke(x, y) /*: 5 4 3 */
{
   var _loc2_ = this.attachMovie("Puff", "s" + objCount, objCount);
   objCount++;
   _loc2_._x = x + 4 * Math.random() - 2;
   _loc2_._y = y + 4 * Math.random() - 2;
   _loc2_._xscale = _loc2_._yscale = 5 + 10 * Math.random();
   _loc2_.onEnterFrame = function()
   {
      this._xscale = this._yscale += 6;
      this._alpha -= 8;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
}
function makeArrow() /*: 7 */
{
   var _loc4_ = this.attachMovie("Arrow", "iceArrow", ARROW_DEPTH);
   if(char._xscale < 0)
   {
      _loc4_._x = char._x + 20;
   }
   else
   {
      _loc4_._x = char._x - 20;
   }
   _loc4_._y = _loc4_.startY = char._y - char._height;
   _loc4_.t = 0;
   _loc4_._xscale = _loc4_._yscale = 0;
   _loc4_.onEnterFrame = function()
   {
      var _loc4_ = _parent._xmouse - this._x;
      var _loc3_ = _parent._ymouse - this._y;
      this._rotation = 57.29577951308232 * Math.atan2(_loc4_, -_loc3_);
      this.t += 0.2;
      this._y = this.startY + 4 * Math.sin(this.t);
      this._xscale = this._yscale += (100 - this._xscale) / 4;
   };
   _root.iface.clickMap._visible = true;
}
function doFireball(x, y) /*: 7 6 5 */
{
   var _loc2_ = this.attachMovie("FireBall", "f" + fireCount, fireCount);
   _loc2_._xscale = _loc2_._yscale = 200;
   _loc2_._x = x;
   _loc2_._y = y;
   fireCount++;
   if(fireCount >= FIRE_DEPTH + 100)
   {
      fireCount = FIRE_DEPTH;
   }
   var _loc4_ = char._x - _loc2_._x;
   var _loc3_ = char._y - _loc2_._y;
   _loc2_.vx = 5 * Math.random() + 5;
   _loc2_.vy = 0;
   _loc2_.onEnterFrame = function()
   {
      this._rotation += 27;
      this.vy += gravity;
      this._x += this.vx;
      this._y += this.vy;
      if(this._x > rightLimit)
      {
         this.removeMovieClip();
      }
      else if(this._y + this._height / 2 >= baseGround)
      {
         this._y = baseGround - this._height / 2;
         this.vy *= -0.96;
      }
      if(this.hitTest(char.avatar.hit) == true)
      {
         immolate(this._x, this._y);
         this.removeMovieClip();
         doCharHit("boom", 10);
      }
   };
}
function doCharHit(snd, damage, delx)
{
   if(invincible == true)
   {
      return;
   }
   if(delx == null)
   {
      delx = 8;
   }
   invincible = true;
   recoverID = setInterval(this, "doRecover", 1500);
   char.climbOff();
   char.hitChar(-6, -15, delx);
   _root.showSound(snd, char._x, char._y - 50, 2);
   if(damage != null)
   {
      this.heat += damage;
   }
}
function doRecover()
{
   clearInterval(recoverID);
   invincible = false;
}
function immolate(x, y) /*: 4 3 2 */
{
   var mc = this.createEmptyMovieClip("imm" + objCount, objCount);
   objCount++;
   mc._x = x;
   mc._y = y;
   var clip;
   var t = 0;
   mc.onEnterFrame = function()
   {
      t++;
      clip = mc._parent.attachMovie("Flame", "imm" + objCount, objCount);
      objCount++;
      clip._x = this._x + 24 * Math.random() - 12;
      clip._y = this._y + 24 * Math.random() - 12;
      clip._xscale = clip._yscale = 5;
      clip.onEnterFrame = function()
      {
         this._alpha -= 4;
         this._xscale = this._yscale += 16;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
      if(t >= 10)
      {
         this.removeMovieClip();
      }
   };
}
function explode(x, y) /*: 6 5 4 */
{
   function update()
   {
      this._x += this.vx;
      this._y += this.vy;
      this.vy *= 0.9;
      this.vx *= 0.9;
      this._alpha -= 2;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   }
   var mc = this.createEmptyMovieClip("explosion", 500);
   mc._x = x;
   mc._y = y;
   var t = 0;
   mc.onEnterFrame = function()
   {
      var _loc2_ = undefined;
      for(var _loc3_ = 0; _loc3_ < 3; _loc3_++)
      {
         _loc2_ = mc.attachMovie("Sparkle", "s" + t + "_" + _loc3_, t * 10 + _loc3_);
         _loc2_._x = 0;
         _loc2_._y = 0;
         _loc2_._xscale = _loc2_._yscale = 50 + 50 * Math.random();
         _loc2_.vx = 16 * Math.random() - 8;
         _loc2_.vy = 16 * Math.random() - 8;
         _loc2_.onEnterFrame = update;
      }
      t++;
      if(t >= 5)
      {
         delete this.onEnterFrame;
      }
   };
}
function doUpdate()
{
   if(invincible == true || bossAI.isActive() == false)
   {
      return;
   }
   else if(char.avatar.hit.hitTest(dragon.backHit) || char.avatar.hit.hitTest(dragon.frontHit))
   {
      char.hitChar(-6, -15, 15);
      _root.showSound("ouch", char._x + 20, char._y, 2);
      invincible = true;
      recoverID = setInterval(this, "doRecover", 2000);
   }
}
function dropRock()
{
   function slideIn()
   {
      this._y += -this._y / 8;
      this._x += 4 * Math.random() - 2;
      if(this._y > -2)
      {
         this._y = 0;
         this.onEnterFrame = doShake;
      }
   }
   function doShake()
   {
      this._x += 6 * Math.random() - 3;
      if(++this.t >= 20)
      {
         this.onEnterFrame = doFall;
      }
   }
   function doFall()
   {
      this.vy += 0.5;
      this._y += this.vy;
      if(this.hitTest(char.avatar.hit) == true)
      {
         doCharHit("ouch");
      }
      else if(this._y > baseGround)
      {
         rockLocs &= this.i ^ 4294967295.0;
         this.removeMovieClip();
      }
   }
   var _loc2_ = this.attachMovie("Stalactite", "rock" + objCount, objCount);
   objCount++;
   _loc2_._y = upLimit - _loc2_._height;
   setRockLoc(_loc2_);
   _loc2_.vy = 0;
   _loc2_.t = 0;
   _loc2_.onEnterFrame = slideIn;
}
function setRockLoc(r)
{
   var _loc4_ = Math.floor((rightLimit - leftLimit) / 10);
   var _loc2_ = undefined;
   var _loc1_ = undefined;
   var _loc3_ = 0;
   do
   {
      _loc2_ = Math.floor(Math.random() * _loc4_);
      _loc1_ = 1 << _loc2_;
      _loc3_++;
   }
   while((rockLocs & _loc1_) != 0 && _loc3_ < 4);
   r.i = _loc1_;
   r._x = 10 * _loc2_;
   rockLocs |= _loc1_;
}
function doLose()
{
   delete this.onEnterFrame;
   clearInterval(heatID);
   if(shakeID != -1)
   {
      clearInterval(shakeID);
      shakeID = -1;
   }
   bossAI.stopBoss();
   _root.popup("astro_fail.swf");
}
function doEndScene()
{
   delete this.onEnterFrame;
   clearInterval(heatID);
   _root.takeClick._visible = true;
   this.useTargetControl = true;
   char.clickTarget(915, baseGround);
   this.panChar = dragon;
}
function finalShake()
{
   if(shakeID != -1)
   {
      return;
   }
   var scene = this;
   this.jiggleBridge(2);
   var _loc2_ = new Object();
   _loc2_.A = 30;
   _loc2_.t = 0;
   _loc2_.shake = function()
   {
      scene._y = this.A * (Math.random() - 0.5);
      this.A--;
      if(this.A <= 0)
      {
         clearInterval(shakeID);
         shakeID = -1;
      }
   };
   shakeID = setInterval(_loc2_, "shake", 30);
}
function shakeRoom()
{
   if(shakeID != -1)
   {
      return;
   }
   var scene = this;
   this.jiggleBridge(1);
   var _loc2_ = new Object();
   _loc2_.A = 20;
   _loc2_.shake = function()
   {
      scene._y = this.A * (Math.random() - 0.5);
      this.A--;
      if(this.A <= 0)
      {
         clearInterval(shakeID);
         shakeID = -1;
         scene.dropRock();
      }
   };
   shakeID = setInterval(_loc2_, "shake", 30);
}
function jiggleBridge(a)
{
   var t = 0;
   bridge.onEnterFrame = function()
   {
      t += 0.6;
      this._rotation = a * Math.sin(t);
      if(t >= 30)
      {
         delete this.onEnterFrame;
         this._rotation = 0;
      }
   };
}
function dropBridge()
{
   var vy = 0;
   delete bridge.onEnterFrame;
   bridge.onEnterFrame = function()
   {
      vy += gravity / 2;
      this._y += vy;
      if(this._y > downLimit + 30)
      {
         delete this.onEnterFrame;
      }
   };
}
function throwOrb()
{
   orb._y = downLimit + 100;
   orb._x = 700;
   orb._visible = true;
   orb.vy = -50;
   this.panChar = orb;
   orb.onEnterFrame = function()
   {
      this._y += this.vy;
      this.vy += gravity;
      if(this.vy > 0 && this._y + this._height / 2 > downLimit + 100)
      {
         delete this.onEnterFrame;
         doWin();
      }
   };
}
function getChar()
{
   return this.char;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 7821111, 2891798, "squint", 1, 1, "redKnight", "bald", "redKnight", "redKnight", "redKnight", 1, 1, 1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function doWin()
{
   char.action("celebrate");
   char.avatar.completeEvent("beatFireBoss");
   panChar = char1;
   _root.takeClick._visible = true;
   char1.Static = true;
   char1.isChar = true;
   char1.maxSpeed = 20;
   char1.clickClipTarget(winTarget);
   winTarget.targetFunction = function()
   {
      _root.manualSay(char1, "We have been fooled by the\nBinary Bard! He must be\nholding the Princess elsewhere!");
      char1.sayFunction = function()
      {
         _root.manualSay(char1, "I will go with you\nto find this tyrant!");
         char1.sayFunction = function()
         {
            char.loadScene("RocketFire", 530, 540);
         };
      };
   };
}
baseGround = 786;
gravity = 1.5;
leftLimit = 0;
rightLimit = 1280;
upLimit = 0;
downLimit = 860;
roomName = "Fire Planet 3";
roomNo = 176;
hasItems = false;
var BAR_DEPTH = 9000;
var FIRE_DEPTH = 700;
var ARROW_DEPTH = 100;
var OBJ_DEPTH = 10000;
var BOX_DEPTH = 100000;
var objCount;
var fireCount;
var invincible;
_root.createEmptyMovieClip("iface", _root.navDepth - 100);
_root.iface.loadMovie("popups/astro_iface.swf");
var bossAI;
var heat;
var heatID;
var heatBar;
var panID;
var shakeID;
var recoverID;
var rockLocs;
_root.navBar._visible = false;
_root.makeBackground();
_root.makeBackdrop();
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
      return;
   }
   for(var _loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
