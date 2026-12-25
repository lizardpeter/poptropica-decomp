function init()
{
   initUnicorn();
   life = MAX_LIFE;
   invincible = false;
   this.onEnterFrame = doLoop;
   enemies = new Object();
   lifeBar.swapDepths(BAR_DEPTH);
   lifeBar._visible = true;
   setLife();
   this.gunID = -1;
   this.gunPower = 0;
   this.onMouseDown = startGun;
   this.onMouseUp = fireGun;
   spawnID = setInterval(this, "doSpawn", 3000);
   initHills();
   initThorns();
}
function initThorns()
{
   var _loc1_ = undefined;
   var _loc3_ = 0;
   for(var _loc2_ = 0; _loc2_ < 20; _loc2_++)
   {
      _loc1_ = attachMovie("Thorn", "thorn" + thornCount, thornCount++);
      _loc1_._x = _loc3_ + 20 * Math.random() - 10;
      _loc3_ += _loc1_._width / 2;
      _loc1_._y = 480 + 20 * Math.random();
      _loc1_._yscale = Math.random() * 40 + 30;
      _loc1_._xscale = _loc1_._yscale + Math.random() * 30;
      if(Math.random() < 0.5)
      {
         _loc1_._xscale *= -1;
      }
      _loc1_.speedOffset = -8;
      _loc1_.onEnterFrame = flyBy;
   }
}
function initHills()
{
   HILL_RANGE = hills2._x - hills1._x;
   fillHills(hills1);
   fillHills(hills2);
   hills1.onEnterFrame = moveHills;
}
function fillHills(h)
{
   var _loc1_ = undefined;
   var _loc2_ = 0;
   var _loc5_ = undefined;
   var _loc4_ = 0;
   do
   {
      _loc5_ = h._width;
      _loc1_ = h.attachMovie("Hill", "h" + _loc2_, _loc2_);
      _loc2_++;
      _loc1_._xscale = _loc1_._yscale = 50 + 90 * Math.random();
      _loc1_._x = _loc5_ - _loc4_ / 3 * Math.random();
      _loc4_ = _loc1_._width;
   }
   while(h._width < HILL_RANGE);
}
function moveHills()
{
   hills1._x -= 1;
   hills2._x -= 1;
   if(hills1._x + hills1._width < 0)
   {
      hills1._x = hills2._x + hills2._width;
   }
   else if(hills2._x + hills2._width < 0)
   {
      hills2._x = hills1._x + hills1._width;
   }
}
function darkCloud()
{
   cloud = attachMovie("DarkCloud", "dark" + thunderCount, thunderCount);
   thunderCount--;
   cloud._x = 900;
   cloud._y = 40 + Math.random() * 160;
   cloud._yscale = Math.random() * 20 + 90;
   cloud._xscale = cloud._yscale + 30 + 20 * Math.random();
   if(Math.random() < 0.5)
   {
      cloud._xscale *= -1;
   }
   cloud.t = 0;
   cloud.onEnterFrame = function()
   {
      this._x -= 5;
      if(this._x + Math.abs(this._width) < 0)
      {
         this.removeMovieClip();
      }
      if(this.t++ % 90 == 0)
      {
         doBolt(this);
      }
   };
}
function doBolt(c)
{
   var _loc2_ = this.attachMovie(BOLT, "b" + thunderCount, thunderCount);
   thunderCount--;
   _loc2_.myType = BOLT;
   _loc2_._x = c._x;
   _loc2_._y = c._y;
   _loc2_._yscale = 100 + 32 * Math.random();
   _loc2_.t = 0;
   _loc2_.onEnterFrame = function()
   {
      this._x = c._x;
      this._y = c._y;
      if(++this.t == 20)
      {
         this.removeMovieClip();
      }
      else if(invincible == false && this.hitTest(unicorn.bodyHit) == true)
      {
         doHit(this);
      }
   };
}
function doLoop()
{
   myTimer += 0.1;
   if(30 * Math.random() < 1)
   {
      cloud = attachMovie("Cloud", "cloud" + objCount, objCount++);
      cloud._alpha = 50;
      cloud._x = 900;
      cloud._y = 480 * Math.random();
      cloud._yscale = Math.random() * 100 + 50;
      cloud._xscale = cloud._yscale + Math.random() * 50;
      cloud.speedOffset = (cloud._yscale - 50) / 20;
      cloud.onEnterFrame = flyBy;
   }
   if(Math.random() < 0.07)
   {
      thorn = attachMovie("Thorn", "thorn" + thornCount, thornCount++);
      if(thornCount > ENEMY_DEPTH)
      {
         thornCount = THORN_DEPTH;
      }
      thorn._x = 900;
      thorn._y = 480 + 20 * Math.random();
      thorn._yscale = Math.random() * 40 + 20;
      thorn._xscale = thorn._yscale + Math.random() * 30;
      if(Math.random() < 0.5)
      {
         thorn._xscale *= -1;
      }
      thorn.speedOffset = -8;
      thorn.onEnterFrame = flyBy;
   }
   checkHit();
}
function initUnicorn()
{
   unicorn.char.avatar.gotoAndPlay("ride");
   unicorn.swapDepths(PLAYER_DEPTH);
   unicorn._visible = true;
   unicorn.lance.c1._alpha = 0;
   unicorn.lance.c2._alpha = 0;
   unicorn.lance.c3._alpha = 0;
   unicorn.lance.c4._alpha = 0;
   unicorn.lance.xsave = unicorn.lance._x;
}
function doSpawn()
{
   var _loc2_ = Math.random();
   if(_loc2_ < 0.65)
   {
      makeSwarm();
   }
   else if(_loc2_ < 0.9)
   {
      doMissle(900, unicorn._y);
   }
   else
   {
      darkCloud();
   }
   waves--;
   if(waves <= 0)
   {
      clearInterval(spawnID);
      spawnID = setInterval(this, "doBoss", 10000);
   }
}
function checkHit()
{
   if(invincible == true)
   {
      return;
   }
   var _loc1_ = undefined;
   for(var _loc2_ in enemies)
   {
      _loc1_ = enemies[_loc2_];
      if(unicorn.bodyHit.hitTest(_loc1_._x + com.poptropica.models.PopModelConst.__get__gameplayX(), _loc1_._y + com.poptropica.models.PopModelConst.__get__gameplayY(), true) == true)
      {
         doHit(_loc1_);
      }
   }
}
function doLose()
{
   delete this.onMouseDown;
   delete this.onMouseUp;
   this.waves += 10000;
   unicorn.destruct();
}
function doDialog()
{
   var _loc3_ = this.attachMovie("FailDialog", "dialog", DIALOG_DEPTH);
   _loc3_._x = 0;
   _loc3_._y = 0;
   _loc3_.btnRetry.onRelease = function()
   {
      _root.camera.scene.doRetry();
   };
   _loc3_.btnClose.onRelease = function()
   {
      _root.camera.scene.doLose();
   };
}
function checkBossHit()
{
   if(invincible == true || bossAI.isActive() == false)
   {
      return;
   }
   if(boss.hitTest(unicorn.hit) == true)
   {
      this.doHit(boss);
   }
}
function doHit(mc)
{
   invincible = true;
   var _loc4_ = new Object();
   _loc4_.done = function()
   {
      unicorn.char.avatar.stop();
      unicorn.char.avatar.gotoAndPlay("ride");
      unicorn.char.avatar.resetFace();
      invincible = false;
      clearInterval(this.id);
   };
   life -= 20;
   if(life <= 0)
   {
      life = 0;
      doLose();
   }
   else
   {
      _loc4_.id = setInterval(_loc4_, "done", 1800);
   }
   unicorn.char.avatar.gotoAndPlay("dizzy");
   if(mc.myType == FIREFLY)
   {
      Explosion.Explode(this, mc._x, mc._y, ++objCount);
      unicorn._x -= 15;
      _root.showSound("pow", mc._x, mc._y, 2, true);
      killEnemy(mc);
   }
   else if(mc.myType == MISSLE)
   {
      Explosion.Explode(this, mc._x, mc._y, ++objCount);
      unicorn._x -= 30;
      _root.showSound("boom", mc._x, mc._y, 2, true);
      removeEnemy(mc);
   }
   else if(mc.myType == BOLT)
   {
      _root.showSound("shock", unicorn._x, unicorn._y - 20, 2, true);
   }
   else
   {
      _root.showSound("ouch", mc._x, mc._y, 2, true);
      unicorn._x -= 50;
   }
   setLife();
}
function startGun()
{
   this.gunPower = 5;
   if(this.gunID == -1)
   {
      this.gunID = setInterval(this, "chargeGun", 50);
   }
   delete this.unicorn.lance.c1.onEnterFrame;
   unicorn.lance.c1._alpha = 0;
   unicorn.lance.c2._alpha = 0;
   unicorn.lance.c3._alpha = 0;
   unicorn.lance.c4._alpha = 0;
}
function chargeGun()
{
   this.gunPower += 7;
   if(this.gunPower > MAX_POWER)
   {
      this.gunPower = MAX_POWER;
   }
   var _loc3_ = Math.floor(this.gunPower / 25);
   var _loc2_ = unicorn.lance["c" + _loc3_];
   if(_loc2_._alpha < 100)
   {
      _loc2_._alpha += 20;
   }
   unicorn.lance.laserOrb._xscale = unicorn.lance.laserOrb._yscale = gunPower;
}
function fireGun()
{
   unicorn.lance.laserOrb._xscale = unicorn.lance.laserOrb._yscale = 0;
   clearInterval(this.gunID);
   this.gunID = -1;
   if(gunPower < 2)
   {
      return;
   }
   lasers++;
   if(lasers == OBJECT_DEPTH)
   {
      lasers = PLAYER_DEPTH + 1;
   }
   var _loc2_ = this.attachMovie("LASER", "blast" + lasers, lasers);
   _loc2_._yscale = gunPower * 3.5;
   _loc2_._x = unicorn._x + unicorn.lance._x;
   _loc2_._y = unicorn._y;
   _loc2_.power = gunPower;
   _loc2_.t = 0;
   _loc2_.onEnterFrame = doBlast;
   var _loc3_ = unicorn.lance;
   _loc3_._x += (0 - gunPower / 100) * 20;
   _loc3_.onEnterFrame = function()
   {
      if(this._x < this.xsave)
      {
         this._x++;
      }
      else
      {
         this._x = this.xsave;
         delete this.onEnterFrame;
      }
   };
   _loc3_.c1.onEnterFrame = function()
   {
      if(this._alpha > 0)
      {
         this._parent.c4._alpha -= 5;
         this._parent.c3._alpha -= 5;
         this._parent.c2._alpha -= 5;
         this._alpha -= 5;
      }
      else
      {
         delete this.onEnterFrame;
      }
   };
   this.gunPower = 0;
}
function doBlast()
{
   this._x += 50;
   if(this._x > 700)
   {
      this.removeMovieClip();
   }
   if(bossAI == null)
   {
      _loc2_ = undefined;
      for(var _loc3_ in enemies)
      {
         _loc2_ = enemies[_loc3_];
         if(_loc2_.myType == FIREFLY && this.hit.hitTest(_loc2_) == true)
         {
            Explosion.Pop(_loc2_._parent, _loc2_._x, _loc2_._y, ++objCount);
            killEnemy(_loc2_);
         }
         else if(this.power == MAX_POWER)
         {
            if(_loc2_.myType == MISSLE && this.hit.hitTest(_loc2_) == true)
            {
               Explosion.Explode(this._parent, _loc2_._x, _loc2_._y, ++objCount);
               removeEnemy(_loc2_);
            }
         }
      }
   }
   else
   {
      if(bossAI.isActive() == false)
      {
         return;
      }
      if(this.hitTest(boss) == true)
      {
         if(bossAI.isHittable() == false || this.power < 100 || this.hitTest(boss.hit) == false)
         {
         }
         else
         {
            bossAI.doHit();
         }
      }
   }
}
function flyBy()
{
   this._x -= speed + this.speedOffset;
   if(this._x < X_MIN)
   {
      this.removeMovieClip();
   }
}
function doBoss()
{
   clearInterval(spawnID);
   objCount++;
   var _loc2_ = attachMovie("Phoenix", "boss", BOSS_DEPTH);
   _loc2_._x = 900;
   _loc2_._y = stageHeight / 2;
   bossAI = new Boss(_loc2_);
   _loc2_.bossID = setInterval(this, "checkBossHit", 30);
}
function doMissle(x, y, scale) /*: 5 4 3 0 */
{
   var _loc2_ = attachEnemy(MISSLE);
   _loc2_._x = x;
   _loc2_._y = y;
   if(scale == null)
   {
      scale = 1;
   }
   var vx = -25 * scale;
   _loc2_._xscale *= scale;
   _loc2_.onEnterFrame = function()
   {
      this._x += vx;
      this._y += 4 * Math.random() - 2;
      if(this._x < -this._width)
      {
         removeEnemy(this);
      }
      if(scale > 0)
      {
         makePuff(this._x + this._width, this._y);
      }
      else
      {
         makePuff(this._x, this._y);
      }
   };
}
function makeSmoke(x, y) /*: 5 4 3 */
{
   thornCount++;
   var _loc2_ = attachMovie("Smoke", "smoke" + thornCount, thornCount);
   _loc2_._x = x;
   _loc2_._y = y;
   _loc2_._alpha = 40;
   _loc2_._xscale = _loc2_._yscale = 5;
   _loc2_.onEnterFrame = function()
   {
      this._xscale = this._yscale += 5;
      this._y -= 3 * Math.random();
      this._x += 2 * Math.random() - 1;
      this._alpha -= 2;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
}
function makePuff(x, y) /*: 5 4 3 */
{
   thornCount++;
   var _loc2_ = attachMovie("Smoke", "smoke" + thornCount, thornCount);
   _loc2_._x = x;
   _loc2_._y = y;
   _loc2_._alpha = 40;
   _loc2_._xscale = _loc2_._yscale = 5;
   _loc2_.onEnterFrame = function()
   {
      this._xscale = this._yscale += 5;
      this._alpha -= 2;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
}
function makeSwarm()
{
   if(swarmCount > 0)
   {
      return;
   }
   var _loc2_ = attachEnemy(FIREFLY);
   leader = _loc2_;
   _loc2_._x = 800;
   _loc2_._y = Y_MIN + (Y_MAX - Y_MIN) * Math.random();
   doEnter(_loc2_);
   leader.followers = 0;
   swarmCount = 4 + Math.floor(5 * Math.random());
   swarmID = setInterval(this, "makeDrone", 400);
}
function attachEnemy(type)
{
   enemyCount++;
   if(enemyCount >= BOSS_DEPTH)
   {
      enemyCount = 0;
   }
   var _loc1_ = attachMovie(type, "e" + enemyCount, enemyCount);
   _loc1_.myType = type;
   enemies[_loc1_._name] = _loc1_;
   return _loc1_;
}
function makeDrone()
{
   swarmCount--;
   if(swarmCount == 0)
   {
      clearInterval(swarmID);
   }
   var _loc1_ = attachEnemy(FIREFLY);
   _loc1_._x = 800;
   _loc1_._y = leader._y;
   _loc1_.step = 0;
   _loc1_.leader = leader;
   leader.followers++;
   leader = _loc1_;
   _loc1_.followers = 0;
   _loc1_.onEnterFrame = follow;
}
function doMode(mc)
{
   var _loc1_ = Math.random();
   if(_loc1_ < 0.3)
   {
      sine(mc);
   }
   else if(_loc1_ < 0.5)
   {
      sawtooth(mc);
   }
   else if(_loc1_ < 1)
   {
      circle(mc);
   }
   else
   {
      sine(mc);
   }
}
function doEnter(mc)
{
   mc.vx = -V_MAX;
   mc.onEnterFrame = function()
   {
      this._x += this.vx;
      if(this._x < stageWidth)
      {
         delete this.onEnterFrame;
         doMode(this);
      }
   };
}
function leave(mc)
{
   mc.onEnterFrame = function()
   {
      this._x += -V_MAX;
      if(this._x < X_MIN && this.followers == 0)
      {
         removeEnemy(this);
      }
   };
}
function sine(mc)
{
   var A = V_MAX * Math.random() + 5;
   mc.vx = Math.random() * -V_MAX - 5;
   var t = myTimer;
   mc.onEnterFrame = function()
   {
      this.vy = A * Math.sin(myTimer - t);
      this._x += this.vx;
      this._y += this.vy;
      if(this._x < X_MIN && this.followers == 0)
      {
         removeEnemy(this);
      }
   };
}
function circle(mc) /*: 4 3 */
{
   var A = 10 * Math.random() + 10;
   var dx = -4 * Math.random() - 2;
   var t = myTimer;
   mc.onEnterFrame = function()
   {
      var _loc2_ = myTimer - t;
      this._y += A * Math.cos(_loc2_);
      this._x += -A * Math.sin(_loc2_) + dx;
      if(this._x < X_MIN && this.followers == 0)
      {
         removeEnemy(this);
      }
   };
}
function sawtooth(mc)
{
   mc.vx = -V_MAX * Math.random() - 1;
   mc.vy = V_MAX * Math.random() + 1;
   mc.onEnterFrame = function()
   {
      this._x += this.vx;
      this._y += this.vy;
      if(this._y >= Y_MAX)
      {
         this.vy = -Math.abs(this.vy);
      }
      else if(this._y <= Y_MIN)
      {
         this.vy = Math.abs(this.vy);
      }
      if(this._x < X_MIN && this.followers <= 0)
      {
         removeEnemy(this);
      }
   };
}
function follow()
{
   this.step++;
   if(this.step % 3 == 0)
   {
      delx = this.leader._x - this._x;
      dely = this.leader._y - this._y;
      max = Math.sqrt(delx * delx + dely * dely);
      vMax = max / 10;
      this.vx = vMax * (delx / max);
      this.vy = vMax * (dely / max);
   }
   this._y += this.vy;
   this._x += this.vx;
   if(this._x < X_MIN && this.followers <= 0)
   {
      removeEnemy(this);
   }
}
function killEnemy(mc)
{
   mc._visible = false;
   delete enemies[mc._name];
}
function removeEnemy(mc)
{
   mc.leader.followers--;
   delete enemies[mc._name];
   mc.removeMovieClip();
}
function setLife() /*: 3 */
{
   lifeBar.onEnterFrame = function()
   {
      var _loc2_ = life - this.bar._xscale;
      if(Math.abs(_loc2_) <= 2)
      {
         this.bar._xscale = life;
         delete this.onEnterFrame;
      }
      else
      {
         this.bar._xscale += _loc2_ / 4;
      }
   };
}
var V_MAX = 10;
var HILL_RANGE;
var DIALOG_DEPTH = 1000000;
var BAR_DEPTH = DIALOG_DEPTH - 100;
var OBJECT_DEPTH = 10000;
var PLAYER_DEPTH = 9000;
var BOSS_DEPTH = 8000;
var ENEMY_DEPTH = 5000;
var THORN_DEPTH = 100;
var MAX_POWER = 100;
var FIREFLY = "Firefly";
var MISSLE = "Missle";
var BOLT = "Bolt";
var X_MIN = -200;
var Y_MIN = 10;
var Y_MAX = 470;
var MAX_LIFE = 100;
var myTimer = 0;
var lasers = PLAYER_DEPTH;
var objCount = OBJECT_DEPTH;
var enemyCount = ENEMY_DEPTH;
var thunderCount = BAR_DEPTH - 1;
var thornCount = THORN_DEPTH;
var speed = 10;
var spawnID;
var waves = 20;
var swarmID;
var swarmCount;
var leader;
var enemies;
var life;
var invincible;
var gunPower;
var gunID;
var bossAI;
init();
