function init()
{
   char2.interaction = "phrase";
   char2.talkyText = "Try jumping to the chandelier!";
}
function init2()
{
   bossAI = new FinalBoss(boss, this);
   owlCtrl = new MyOwl(owl, this);
   mp1.onEnterFrame = mp2.onEnterFrame = function()
   {
      this._x = boss._x;
      this.speed = boss.vx;
      this._rotation = boss.body._rotation;
   };
   this.onEnterFrame = doUpdate;
   this.invincible = false;
   this.hit_id = NO_ID;
   c1.plat = cPlat1;
   c2.plat = cPlat2;
   cHit1.chain = chain1;
   cHit1.base = c1;
   cHit2.chain = chain2;
   cHit2.base = c2;
   initLife();
   mkMask();
   initTalk();
   var me = this;
   var _loc3_ = iface.attachMovie("BtnSkip", "skipBtn", 2355);
   _loc3_._x = stageWidth - _loc3_._width;
   _loc3_._y = stageHeight - _loc3_._height;
   _loc3_.onRelease = function()
   {
      me.stopAnims();
   };
   _loc3_.onRollOver = _root.useArrow;
   _root.takeClick._visible = true;
   anim_id = setInterval(this, "showCell", 1000);
}
function initTalk() /*: 3 */
{
   boss.isObject = true;
   owl.isObject = true;
   boss.coordinates = {x: boss._x, y: boss._y};
   boss.talkHeight = 300;
   owl.coordinates = {x: owl._x, y: owl._y};
   owl.talkHeight = 30;
}
function mkMask()
{
   var _loc3_ = this.createEmptyMovieClip("myMask", objCount++);
   _loc3_.beginFill(16777215, 0);
   _loc3_.moveTo(leftLimit, upLimit);
   _loc3_.lineTo(leftLimit, downLimit);
   _loc3_.lineTo(rightLimit, downLimit);
   _loc3_.lineTo(rightLimit, upLimit);
   _loc3_.endFill();
   _loc3_.onRelease = function()
   {
      owlCtrl.doDrop();
   };
   _loc3_.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
}
function showCell()
{
   clearInterval(anim_id);
   this.panChar = cell;
   char2.sayFunction = showBoss;
   _root.manualSay(char2, "Help!!! Mordred captured me and\nplans to make me his bride, so he\ncan rule the universe as king!");
}
function showBoss()
{
   delete char2.sayFunction;
   panChar = boss;
   boss.sayFunction = enterOwl;
   _root.manualSay(boss, "You fool! Nothing can\nstop the power\nof my creations!");
}
function enterOwl()
{
   panChar = owl;
   owl.sayFunction = doTraitor;
   _root.manualSay(owl, "hooooo!\nhooo!");
}
function doTraitor()
{
   panChar = boss;
   boss.sayFunction = stopAnims;
   _root.manualSay(boss, "Merlin!!??\nYou traitor!!!");
}
function stopAnims()
{
   delete boss.sayFunction;
   delete owl.sayFunction;
   delete char2.sayFunction;
   clearInterval(anim_id);
   _root.takeClick._visible = false;
   _root.pointer.gotoAndStop("target");
   doStart();
   unloadMovie(iface.skipBtn);
}
function doStart()
{
   shake_id = NO_ID;
   panChar = owl;
   char.saveEnter = char.onEnterFrame;
   delete char.onEnterFrame;
   curChar = owl;
   owlCtrl.doStart();
   bossAI.doStart();
}
function initLife() /*: 7 */
{
   this.life = MAX_LIFE;
   var _loc4_ = _root.iface.attachMovie("LifeBar", "lifeBar", 12345);
   _loc4_._x = 10;
   _loc4_._y = 10;
   _loc4_.onEnterFrame = function()
   {
      var _loc2_ = life / MAX_LIFE;
      var _loc3_ = 100 * _loc2_ - this.bar._xscale;
      this.bar._xscale += _loc3_ / 8;
   };
   for(_loc3_ = 1; _loc3_ <= 4; _loc3_++)
   {
      _root.iface["w" + _loc3_]._visible = false;
   }
}
function doUpdate()
{
   var _loc3_ = char.getDepth();
   var _loc2_ = boss.getDepth();
   if(char._y <= altarHit._y && _loc3_ > _loc2_)
   {
      char.swapDepths(_loc2_);
   }
   else if(char._y > altarHit._y && _loc3_ < _loc2_)
   {
      char.swapDepths(_loc2_);
   }
   if(invincible == false && bossAI.isAttacking() == true)
   {
      if(curChar.hit.hitTest(boss.body.sword1.hit) || curChar.hit.hitTest(boss.body.sword2.hit))
      {
         this.doHit("whack", 1, 1);
      }
   }
}
function checkHint()
{
   if(char.currentHit == mp1)
   {
      delete this.onEnterFrame;
   }
   if(char._x > 830 && char._y > 500)
   {
      delete this.onEnterFrame;
      this.removeMovieClip();
      invincible = true;
      _root.takeClick._visible = true;
      panChar = char2;
      char.mouseFollow = false;
      char.airControl = false;
      char2.sayFunction = function()
      {
         delete this.sayFunction;
         panChar = char;
         anim_id = setInterval(char._parent, "hintDone", 1000);
      };
      _root.manualSay(char2, "Jump up the robot\nto reach me!");
   }
}
function hintDone()
{
   clearInterval(anim_id);
   _root.takeClick._visible = false;
   invincible = false;
}
function throwStar() /*: 6 */
{
   var _loc3_ = bossAI.getGunLoc();
   theStar.removeMovieClip();
   var _loc2_ = this.attachMovie("Star", "theStar", objCount++, _loc3_);
   _loc2_.vx = 0;
   _loc2_.vy = 0;
   _loc2_.t = 0;
   _loc2_.onEnterFrame = function()
   {
      if(++this.t < 80)
      {
         _loc3_ = owl._x - this._x;
         _loc2_ = owl._y - this._y;
         this.theta = Math.atan2(_loc2_, _loc3_);
      }
      else if(this._x > rightLimit || this._x < 0 || this._y > downLimit || this._y < 0)
      {
         this.removeMovieClip();
      }
      this.vx = 0.75 * (this.vx + STAR_ACC * Math.cos(this.theta));
      this.vy = 0.75 * (this.vy + STAR_ACC * Math.sin(this.theta));
      this._x += this.vx;
      this._y += this.vy;
      if(this.vx > 0)
      {
         this._rotation += 26;
      }
      else
      {
         this._rotation -= 26;
      }
      if(invincible == false && this.hitTest(curChar.hit))
      {
         doHit("ouch", this.vx, this.vy);
         this.removeMovieClip();
      }
   };
}
function throwBomb()
{
   var _loc4_ = bossAI.getGunLoc();
   var _loc3_ = this.attachMovie("Bomb", "b" + objCount, objCount++, _loc4_);
   _loc3_.vx = 16 * Math.random() - 8;
   _loc3_.vy = -6 * Math.random() - 6;
   _loc3_.fuse.stop();
   _loc3_.id = setInterval(this, "startBlink", 7000, _loc3_);
   _loc3_.onRollOver = _root.useArrow;
   _loc3_.onRelease = getBomb;
   _loc3_.onEnterFrame = drop;
}
function startBlink(b)
{
   clearInterval(b.id);
   b.t = 0;
   b.id = setInterval(this, "doBlink", 25, b);
}
function doBlink(b)
{
   b.t++;
   if(b.t >= 40)
   {
      clearInterval(b.id);
      doExplode(b);
   }
   else if(b.t % 4 == 0)
   {
      _loc2_ = b.fuse;
      if(_loc2_._currentframe == 1)
      {
         _loc2_.nextFrame();
      }
      else
      {
         _loc2_.prevFrame();
      }
   }
}
function dropItem(it)
{
   it.vx = owl.vx / 4;
   it.vy = owl.vy / 4;
   it.onRollOver = _root.useArrow;
   it.onRelease = getBomb;
   it.onEnterFrame = drop;
}
function drop()
{
   this.vy += gravity;
   this._x += this.vx;
   this._y += this.vy;
   this._rotation += this.vx;
   if(this._y >= baseGround - 6)
   {
      this._y -= this.vy;
      this.vx *= 0.5;
      this.vy *= -0.3;
      if(Math.abs(this.vy) < 1)
      {
         delete this.onEnterFrame;
         this._y = baseGround - 6;
      }
   }
}
function getBomb()
{
   if(owlCtrl.isActive() == true)
   {
      owlCtrl.getItem(this);
   }
}
function chargeLaser(lx, ly, tgt)
{
   function pullIn()
   {
      this._x += this.vx;
      this._y += this.vy;
      if(this._x * this._x + this._y * this._y <= 4)
      {
         this.removeMovieClip();
      }
      this._alpha += 4;
   }
   var _loc3_ = this.createEmptyMovieClip("e" + objCount, objCount++);
   _loc3_._x = lx;
   _loc3_._y = ly;
   var e;
   var t = 0;
   _loc3_.onEnterFrame = function()
   {
      for(var _loc2_ = 0; _loc2_ < 4; _loc2_++)
      {
         e = this.attachMovie("Energy", "e" + t, t++);
         e._x = 100 * Math.random() - 50;
         e._y = 100 * Math.random() - 50;
         e.vx = 0 - e._x / 10;
         e.vy = 0 - e._y / 10;
         e._alpha = 2;
         e.onEnterFrame = pullIn;
      }
      if(t >= 400)
      {
         delete this.onEnterFrame;
         shootLaser(lx, ly, tgt);
         this.removeMovieClip();
      }
   };
}
function shootLaser(lx, ly) /*: 8 7 6 */
{
   var lz = this.attachMovie("Laser", "l" + objCount, objCount++);
   lz._x = lx;
   lz._y = ly;
   var _loc5_ = curChar._x - lz._x;
   var _loc4_ = curChar._y - lz._y;
   var _loc3_ = Math.atan2(_loc5_, -_loc4_);
   lz._rotation = 57.29577951308232 * _loc3_;
   lz.vx = 30 * Math.sin(_loc3_);
   lz.vy = -30 * Math.cos(_loc3_);
   lz.onEnterFrame = function()
   {
      this._x += this.vx;
      this._y += this.vy;
      if(this.hitTest(cHit1) == true)
      {
         dropChand(c1);
         doBlast(cHit1);
         this.removeMovieClip();
      }
      else if(this.hitTest(cHit2) == true)
      {
         dropChand(c2);
         doBlast(cHit2);
         this.removeMovieClip();
      }
      else if(this.hitTest(curChar.hit) == true)
      {
         if(invincible == false && curChar == char)
         {
            doHit("zap");
         }
         else
         {
            owlCtrl.laserHit(lz);
            _root.showSound("zap", owl._x, owl._y - 50, 2);
         }
         doBlast(curChar);
         this.removeMovieClip();
      }
      else if(this._x > rightLimit || this._x < leftLimit || this._y > downLimit || this._y < upLimit)
      {
         this.removeMovieClip();
      }
   };
   bossAI.laserDone();
}
function stopShake()
{
   if(shake_id == NO_ID)
   {
      return;
   }
   clearInterval(shake_id);
   shake_id = NO_ID;
   this._x = 0;
   this._y = 0;
}
function doPause()
{
   _root.takeClick._visible = true;
   if(hit_id != NO_ID)
   {
      clearInterval(hit_id);
      hit_id = NO_ID;
   }
   if(theStar != undefined)
   {
      theStar.t = 200;
   }
   else
   {
      bossAI.clearStar();
   }
   var _loc3_ = boss._y - 350;
   var _loc2_ = undefined;
   if(boss._x > rightLimit / 2)
   {
      _loc2_ = boss._x - 200;
   }
   else
   {
      _loc2_ = boss._x + 200;
   }
   owlCrtl.stopMolt();
   owlCtrl.moveTo(_loc2_, _loc3_);
   invincible = true;
   delete myMask.onRelease;
   panChar = boss;
}
function shootOwl(lx, ly) /*: 5 4 3 */
{
   _root.manualSay(boss, "Merlin, I've had enough\nof your meddling!");
   anim_id = setInterval(this, "killOwl", 4000, lx, ly);
   owlCtrl.stopMolt();
}
function faceBoss(mc)
{
   if(mc._x > boss._x)
   {
      mc._xscale = 100;
   }
   else
   {
      mc._xscale = -100;
   }
}
function killOwl(lx, ly) /*: 4 3 2 */
{
   clearInterval(anim_id);
   panChar = owl;
   _root.manualSay(owl, "hooo?");
   chargeLaser(lx, ly);
}
function owlDied()
{
   delete owlCtrl;
   curChar = char;
   char.onEnterFrame = char.saveEnter;
   delete char.saveEnter;
   panChar = char;
   this.myMask.removeMovieClip();
   _root.takeClick._visible = false;
   this.invincible = false;
}
function dropChand(ch)
{
   ch.plat.id = null;
   if(char.currentHit == ch.plat)
   {
      char.currentHit = null;
      char.ground = baseGround;
   }
   var _loc2_ = ch.duplicateMovieClip("chand" + objCount, objCount++);
   ch._visible = false;
   _loc2_.lights._visible = false;
   _loc2_.vy = 0;
   _loc2_.omega = 0;
   _loc2_.onEnterFrame = function()
   {
      this.vx = 0.9 * this.vx;
      this.vy = 0.9 * (this.vy + gravity);
      this._y += this.vy;
      this._x += this.vx;
      this._rotation += this.omega;
      if(bossAI.isHittable() && this.hitTest(boss.orb) == true)
      {
         bossAI.doHit();
         this.vy = -2;
         if(boss._x > this._x)
         {
            this.vx = -8;
            this.omega = -1;
         }
         else
         {
            this.vx = 8;
            this.omega = 1;
         }
      }
      else if(this._y >= downLimit)
      {
         this.removeMovieClip();
         restoreChand(ch);
      }
   };
}
function restoreChand(ch)
{
   ch._alpha = 0;
   ch._visible = true;
   ch.onEnterFrame = function()
   {
      this._alpha += 2;
      if(this._alpha >= 100)
      {
         delete this.onEnterFrame;
         this.plat.id = "hit";
      }
   };
}
function doExplode(b) /*: 7 6 */
{
   function blowOut()
   {
      this._alpha -= 5;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
      this._xscale = this._yscale += 9;
      this._x += this.vx;
      this._y += this.vy;
      this.vx *= 0.8;
      this.vy *= 0.8;
   }
   clearInterval(b.id);
   var _loc5_ = this.createEmptyMovieClip("e" + objCount, objCount++);
   _loc5_._x = b._x;
   _loc5_._y = b._y;
   _root.showSound("boom", _loc5_._x, _loc5_._y - 50, 2);
   if(shake_id == NO_ID)
   {
      shake_id = setInterval(this, "shakeRoom", 30);
   }
   _loc5_.t = 0;
   _loc5_.onEnterFrame = function()
   {
      delx = curChar._x - this._x;
      dely = curChar._y + curChar.hit._y - this._y;
      if(delx * delx + dely * dely < BOMB_RADIUS2)
      {
         if(invincible == false)
         {
            doHit(null, delx, dely);
         }
      }
      else if(this.hitTest(boss.orb) == true)
      {
         bossAI.doHit();
      }
      if(this.t++ >= 10)
      {
         stopShake();
         this.removeMovieClip();
      }
      var _loc2_ = undefined;
      for(var _loc3_ = 0; _loc3_ < 3; _loc3_++)
      {
         _loc2_ = this.attachMovie("Flame", "f" + this.t + "_" + _loc3_, 10 * this.t + _loc3_);
         _loc2_._xscale = _loc2_._yscale = 5 * Math.random() + 5;
         _loc2_._x = 4 * Math.random() - 2;
         _loc2_._y = 4 * Math.random() - 2;
         _loc2_.vx = 30 * Math.random() - 15;
         _loc2_.vy = 30 * Math.random() - 15;
         _loc2_.onEnterFrame = blowOut;
      }
   };
   b.removeMovieClip();
}
function dropOrb(x, y) /*: 4 3 2 */
{
   var orb = this.attachMovie("Orb", "bossOrb", objCount++);
   orb._x = x;
   orb._y = y;
   if(boss._x > rightLimit / 2)
   {
      orb.vx = -8;
   }
   else
   {
      orb.vx = 8;
   }
   orb.vy = 0;
   orb.onEnterFrame = function()
   {
      this.vy += 0.5;
      this.vx *= 0.9;
      this._x += this.vx;
      this._y += this.vy;
      this._rotation += this.vx;
      if(this._y >= baseGround - 20)
      {
         this._y -= this.vy;
         this.vx *= 0.8;
         this.vy *= -0.5;
         if(Math.abs(this.vy) < 1)
         {
            delete this.onEnterFrame;
            this._y = baseGround - 20;
            anim_id = setInterval(orb._parent, "panCell", 1800);
            doSmoke(boss, 2);
         }
      }
   };
   killPlats();
}
function killPlats()
{
   mp1.id = mp2.id = null;
   mp1.onEnterFrame = mp2.onEnterFrame = null;
   if(char.currentHit == mp1 || char.currentHit == mp2)
   {
      char.currentHit = null;
      char.ground = baseGround;
   }
}
function doSmoke(clip, amt)
{
   function rise()
   {
      this._alpha -= 3;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
      this._y += this.vy;
      this._xscale = this._yscale += 4;
   }
   var _loc3_ = this.createEmptyMovieClip("bossSmoke", objCount++);
   var smoke;
   var t = 0;
   _loc3_.onEnterFrame = function()
   {
      for(var _loc2_ = 0; _loc2_ < amt; _loc2_++)
      {
         smoke = this.attachMovie("Smoke", "s" + t, t++);
         smoke._x = clip._x + (clip._width - 100) * (Math.random() - 0.5);
         smoke._y = clip._y - clip._height * Math.random();
         smoke.vy = -5 * Math.random();
         smoke._alpha = 40 * Math.random() + 30;
         smoke._xscale = smoke._yscale = 30 * Math.random() + 20;
         smoke.onEnterFrame = rise;
      }
   };
}
function panCell()
{
   clearInterval(anim_id);
   _root.takeClick._visible = true;
   panChar = cell;
   anim_id = setInterval(this, "openCell", 1000);
}
function openCell()
{
   clearInterval(anim_id);
   cell.power.nextFrame();
   cell.onEnterFrame = function()
   {
      this.bars._yscale--;
      if(this.bars._yscale <= 0)
      {
         delete this.onEnterFrame;
         killRobot();
      }
   };
}
function killRobot()
{
   this.panChar = boss;
   bossAI.doLeave(rightLimit + 200);
}
function bossDead()
{
   this.panChar = char1;
   char2.checkHits = true;
   bossSmoke.removeMovieClip();
   doSmoke(char1, 1);
   char1._x = boss._x;
   char1.swapDepths(bossOrb);
   char1.clickTarget(bossOrb._x + 40, bossOrb._y);
   this.onEnterFrame = function()
   {
      if(Math.abs(char1._x - bossOrb._x) < 50)
      {
         delete this.onEnterFrame;
         char1.targetX = char1._x;
         binaryTalk();
      }
   };
}
function binaryTalk()
{
   bossSmoke.removeMovieClip();
   _root.manualSay(char1, "The orb is mine!!!");
   anim_id = setInterval(this, "doPrincess", 2500);
}
function doPrincess()
{
   panChar = char2;
   clearInterval(anim_id);
   if(char1._x > char2._x)
   {
      char2._xscale = -100;
   }
   _root.manualSay(char2, "I don't think so!");
   anim_id = setInterval(this, "attackBard", 3000);
}
function attackBard()
{
   clearInterval(anim_id);
   char2.ground = baseGround;
   char2.maxSpeed = char2.runMaxSpeed;
   char2.clickTarget(char1._x, char1._y);
   this.onEnterFrame = function()
   {
      if(Math.abs(char1._x - char2._x) < 20)
      {
         delete this.onEnterFrame;
         doPow();
      }
   };
}
function doPow()
{
   var _loc2_ = 10;
   if(char2._x > char1._x)
   {
      _loc2_ = -10;
   }
   char1.hitChar(-6, -15, _loc2_, "pow");
   this.onEnterFrame = function()
   {
      char1.targetX = char1._x;
      if(char1.charState == "stand")
      {
         delete this.onEnterFrame;
         char1.action("dizzy");
      }
   };
   anim_id = setInterval(this, "pTalk1", 1000);
}
function pTalk1()
{
   clearInterval(anim_id);
   if(char._x > char2._x)
   {
      char2._xscale = -100;
   }
   else
   {
      char2._xscale = 100;
   }
   char2.sayFunction = pTalk2;
   _root.manualSay(char2, "Thank you for finding me!\nMordred deceived us all.");
}
function pTalk2()
{
   char2.sayFunction = pTalk3;
   _root.manualSay(char2, "This orb will restore power to\nArturus, and without it Mordred\nwill be trapped here forever.");
}
function pTalk3()
{
   char2.sayFunction = win;
   _root.manualSay(char2, "Now let's get\nout of here!");
}
function win()
{
   delete char2.sayFunction;
   char.avatar.completeEvent("beatMordred");
   _root.popup("astro_end.swf");
}
function doHit(snd, dx, dy) /*: 6 3 5 4 */
{
   if(snd != null)
   {
      _root.showSound(snd, curChar._x, curChar._y - 50, 2);
   }
   if(curChar == owl)
   {
      owlCtrl.doHit(dx, dy);
   }
   else
   {
      char.hitChar(-6, -15, -10);
   }
   this.invincible = true;
   life -= 20;
   if(life <= 0)
   {
      life = 0;
      bossAI.setHit(false);
      hit_id = setInterval(this, "doLose", 1000);
   }
   else if(hit_id == NO_ID)
   {
      hit_id = setInterval(this, "recover", 3000);
   }
}
function doLose()
{
   clearInterval(hit_id);
   delete this.onEnterFrame;
   this.invincible = true;
   owlCtrl.doPause();
   bossAI.doPause();
   if(shakeID != NO_ID)
   {
      clearInterval(shakeID);
   }
   _root.popup("astro_fail.swf");
}
function dropSword(sword, x, y, speed) /*: 7 3 6 5 4 */
{
   function sdrop()
   {
      this._x += this.aspeed;
      this._y += this.vy;
      this.vy += gravity;
      this._rotation += this.aspeed;
      if(this._y > downLimit)
      {
         this.removeMovieClip();
      }
   }
   var _loc2_ = this.attachMovie("Sword", "swd" + objCount, objCount++);
   _loc2_._x = x;
   _loc2_._y = y;
   _loc2_.aspeed = speed;
   _loc2_._rotation = sword._rotation;
   _loc2_._xscale = sword._xscale;
   _loc2_.onEnterFrame = sdrop;
   _loc2_.vy = 0;
   sword._visible = false;
}
function shakeRoom()
{
   this._x = 8 * Math.random() - 4;
   this._y = 8 * Math.random() - 4;
}
function doBlast(mc)
{
   function anim()
   {
      this._x += this.vx;
      this._y += this.vy;
      this._alpha -= 4;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   }
   var _loc2_ = undefined;
   var _loc4_ = 70 * Math.random() + 10;
   for(var _loc3_ = 0; _loc3_ < 4; _loc3_++)
   {
      objCount++;
      _loc2_ = this.attachMovie("Laser", "lz" + objCount + _loc3_, objCount + _loc3_);
      _loc2_._xscale = 36;
      _loc2_._yscale = 32;
      _loc2_._x = mc._x;
      _loc2_._y = mc._y;
      _loc2_._rotation = _loc4_;
      _loc2_.vx = 10 * Math.sin(_loc4_ * 0.017453292519943295);
      _loc2_.vy = -10 * Math.cos(_loc4_ * 0.017453292519943295);
      _loc4_ += 90;
      _loc2_.onEnterFrame = anim;
   }
}
function recover()
{
   clearInterval(hit_id);
   hit_id = NO_ID;
   invincible = false;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16768982, 15893790, "squint", 1, "cyberJester", "cyberJester", "cyberJester", "cyberJester", "cyberJester", 1, 1, 1, 1);
   char1.avatar.meanEyes();
   char1.avatar.nextFrame();
   char1.Static = true;
   char1.maxSpeed = char1.runMaxSpeed;
   char2.createNPC(0, 0, 0, 0, "specific", 0, null, 16770993, 9525299, "squint", "astroPrincess", "astroPrincess", 1, "astroPrincess", "astroPrincess", "astroPrincess", 1, 1, 1, "astroPrincess");
   char2.avatar.nextFrame();
   char2.Static = true;
   char2.isMasked = true;
   _root.nextFrame();
}
var stageWidth = com.poptropica.models.PopModelConst.__get__gameplayWidth();
var stageHeight = com.poptropica.models.PopModelConst.__get__gameplayHeight();
baseGround = 792;
var gravity = 1.5;
leftLimit = 0;
rightLimit = 1878;
upLimit = 0;
downLimit = 814;
roomName = "Cathedral 2";
roomNo = 172;
hasItems = false;
var iface = _root.createEmptyMovieClip("iface", _root.navDepth + 100);
iface.loadMovie("popups/astro_iface.swf");
var STAR_ACC = 2;
var NO_ID = -1;
var DROP_DEPTH = 900000;
var MAX_LIFE = 100;
var life;
var invincible;
var hit_id;
var anim_id;
var shake_id;
var curChar;
var bossAI;
var owlCtrl;
var BOMB_RADIUS = 44;
var BOMB_RADIUS2 = BOMB_RADIUS * BOMB_RADIUS;
var objCount = 100;
_root.navBar._visible = false;
createEmptyMovieClip("giveHint", getNextHighestDepth());
giveHint.onEnterFrame = checkHint;
_root.makeBackground();
_root.makeBackdrop();
var Chars = new Array();
Chars.push(char);
numChars = 2;
var loader = new MovieClipLoader();
loader.loadClip("char.swf", char);
for(var i = 1; i <= numChars; i++)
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
      delete loader;
      for(_loc2_ = 1; _loc2_ <= numChars; _loc2_++)
      {
         delete this["loader" + _loc2_];
      }
      initChars();
      delete Chars;
      delete numChars;
      removeMovieClip(loadCheck);
      return;
   }
   for(_loc2_ = 0; _loc2_ < Chars.length; _loc2_++)
   {
      if(Chars[_loc2_].loadingFinished)
      {
         Chars.splice(_loc2_, 1);
      }
   }
};
