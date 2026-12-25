function loadMech()
{
   char.isChar = true;
   delete char.onPress;
   delete char.onRollOver;
   this.cookie = char.avatar.FunBrain_so.data;
   if(!cookie.userData)
   {
      cookie.userData = new Object();
   }
   if(!cookie.userData.mechData)
   {
      cookie.userData.mechData = new Object();
      cookie.userData.mechData.inMech = false;
      cookie.userData.mechData.mechScene = "SteamGarage";
      cookie.userData.mechData.mechX = 1568;
      cookie.userData.mechData.mechY = 500;
      cookie.userData.mechData.toolFrame = 1;
   }
   var _loc3_;
   if(cookie.userData.mechData.inMech || cookie.userData.mechData.mechScene == _root.desc)
   {
      if(cookie.userData.mechData.inMech)
      {
         mech._x = cookie[_root.desc + "xPos"];
         mech._y = cookie[_root.desc + "yPos"];
      }
      else
      {
         mech._x = cookie.userData.mechData.mechX;
         mech._y = cookie.userData.mechData.mechY;
      }
      _loc3_ = new MovieClipLoader();
      _loc3_.loadClip("scenes/islandSteam/assets/mech.swf",mech);
      createEmptyMovieClip("mechLoadCheck",getNextHighestDepth());
      mechLoadCheck.onEnterFrame = function()
      {
         if(mech.loadingFinished)
         {
            delete this.onEnterFrame;
            initMech();
         }
      };
   }
   else
   {
      mech._visible = false;
      _root.nextFrame();
   }
}
function initMech()
{
   mech.createBackPlayer();
   mech.avatar.nextFrame();
   mech.char._visible = false;
   delete mech.onRollOver;
   delete mech.onPress;
   mech.avatar.hull.tool.gotoAndStop(cookie.userData.mechData.toolFrame);
   if(cookie.userData.mechData.inMech)
   {
      savedInit = init;
      init = function()
      {
         savedInit();
         mech._xscale = 100 * cookie.dir;
         mech.avatar.enterMech();
      };
   }
   _root.nextFrame();
}
function init()
{
   scaleScene();
   setElevators();
   if(char.avatar.checkEvent("steam_beatBoss") == true)
   {
      boss0._visible = boss1._visible = boss2._visible = false;
      acid._visible = gunStem1_0._visible = gunStem1_1._visible = gunStem2_0._visible = gunStem2_1._visible = false;
      gun1_0._visible = gun1_1._visible = gun2_0._visible = gun2_1._visible = false;
      wall0._visible = wall1._visible = wall2._visible = false;
      wall0.id = wall1.id = wall2.id = null;
   }
   else
   {
      bitmapArt(gunStem1_0);
      bitmapArt(gunStem1_1);
      bitmapArt(gunStem2_0);
      bitmapArt(gunStem2_1);
      mech.avatar.hull.tool.maxLife = 20;
   }
   player.talkHeight = player._height * scaleFactor;
   mech.talkHeight = mech._height * scaleFactor;
}
function init2()
{
   if(char.avatar.checkEvent("steam_beatBoss") != true)
   {
      enemies = {};
      initBosses();
      introPan();
      depth = 100;
      timer = 0;
      boss.doStart();
      bg.toxin._xscale = bg.toxin._yscale = 50;
      bg.toxinSplash._xscale = bg.toxinSplash._yscale = 50;
   }
}
function initBosses()
{
   boss0.init();
   boss1.init();
   boss2.init(true);
   boss0.funcName = boss1.funcName = boss2.funcName = "enemyHit";
   boss0.hitSpin = boss1.hitSpin = boss2.hitSpin = 0;
   boss0.hitVSpeed = boss1.hitVSpeed = boss2.hitVSpeed = -20;
   boss0.hitSpeed = boss1.hitSpeed = 20;
   boss2.hitSpeed = 20;
   boss0.chooseTarget = boss1.chooseTarget = boss2.chooseTarget = mechHit;
   boss0.whackFunction = boss0.toxinFunction = boss1.whackFunction = boss1.toxinFunction = boss2.whackFunction = boss2.toxinFunction = hitBoss;
   gun1_0.init();
   gun1_1.init();
   gun2_0.init(true);
   gun2_1.init(true);
   curBoss = 0;
   enemies.boss = boss = boss0;
   boss.id = "hit";
}
function killBoss()
{
   delete boss.whackFunction;
   boss.toxinFunction;
   boss.chooseTarget;
   delete boss.hitSpeed;
   boss.hitVSpeed;
   boss.hitSpin;
   boss.funcName;
   delete boss.id;
   hitCount = 0;
   boss.doKill();
   this["gun" + curBoss + "_" + 0].turnTo(80);
   this["gun" + curBoss + "_" + 1].turnTo(80);
   this["wall" + curBoss].id = null;
   this["wall" + curBoss]._visible = false;
   curBoss++;
   if(curBoss < 3)
   {
      if(curBoss == 1)
      {
         acid.vy *= 3;
      }
      startBoss(curBoss);
      if(curBoss == 2)
      {
         startBomb();
      }
   }
   else
   {
      doWin();
   }
}
function stopBoss(n)
{
   var _loc2_ = this["gun" + n + "_" + 0];
   if(_loc2_ != null)
   {
      _loc2_.doStop();
   }
   _loc2_ = this["gun" + n + "_" + 1];
   if(_loc2_ != null)
   {
      _loc2_.doStop();
   }
   this["boss" + n].id = null;
   this["boss" + n].doStop();
}
function startBoss(n)
{
   var _loc2_ = this["gun" + n + "_" + 0];
   if(_loc2_ != null)
   {
      _loc2_.doStart();
   }
   _loc2_ = this["gun" + n + "_" + 1];
   if(_loc2_ != null)
   {
      _loc2_.doStart();
   }
   enemies.boss = boss = this["boss" + n];
   boss.id = "hit";
   boss.doStart();
   curBoss = n;
}
function startBomb()
{
   if(bombs.length == 0)
   {
      delete bombs;
      return undefined;
   }
   var _loc1_ = Math.floor(Math.random() * bombs.length);
   bombs[_loc1_].t = 220 + 212 * Math.random();
   bombs[_loc1_].onEnterFrame = waitBomb;
   bombs.splice(_loc1_,1);
}
function waitBomb()
{
   if(this.t-- <= 0 && char._y < 1000 && char._x > 1000)
   {
      this.vy = 0;
      this.t = 62;
      this.bx = this._x;
      this.by = this._y;
      this.onEnterFrame = wiggle;
      startBomb();
   }
}
function wiggle()
{
   if(--this.t <= 0)
   {
      this.onEnterFrame = doDrop;
   }
   else
   {
      this._y = this.by - 2 + 4 * Math.random();
      this._x = this.bx - 2 + 4 * Math.random();
   }
}
function doDrop()
{
   this.vy += 1;
   this._y += this.vy;
   if(this._y > 790)
   {
      delete this.onEnterFrame;
      explode(this);
   }
}
function explode(b)
{
   function spread()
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
   b._visible = false;
   _root.showSound("boom",b._x * scaleFactor,b._y * scaleFactor,2);
   var _loc7_ = b._x - char._x;
   var _loc6_ = b._y - char._y;
   if(Math.sqrt(_loc7_ * _loc7_ + _loc6_ * _loc6_) < 150)
   {
      char.hitChar(0,-30,-32);
   }
   var _loc3_;
   var _loc5_ = 0;
   while(_loc5_ < 10)
   {
      _loc3_ = this.attachMovie("Gas","g" + depth,++depth);
      _loc3_._x = b._x + b._width * (-0.5 + Math.random());
      _loc3_._y = b._y + b._height * (-0.5 + Math.random());
      _loc3_.vx = -30 + 60 * Math.random();
      _loc3_.vy = -40 + 60 * Math.random();
      _loc3_._alpha = 60 + 20 * Math.random();
      _loc3_.onEnterFrame = spread;
      _loc5_ = _loc5_ + 1;
   }
}
function pauseGuns()
{
   this["gun" + curBoss + "_" + 0].doStop();
   this["gun" + curBoss + "_" + 1].doStop();
}
function resumeGuns()
{
   this["gun" + curBoss + "_" + 0].doStart();
   this["gun" + curBoss + "_" + 1].doStart();
}
function gameLoop()
{
   if(boss.head._currentframe == BossHead.HURT || boss.head._currentframe == BossHead.SNARL || boss.head._currentframe == BossHead.RAM)
   {
      return undefined;
   }
   if(Math.abs(boss._x - char._x) < 400 || ++timer % 120 == 0)
   {
      if(Math.abs(boss._x - char._x) > 750 || Math.abs(char._y - boss._y) > 400)
      {
         return undefined;
      }
      pauseGuns();
      boss.doRam();
   }
}
function doWin()
{
   delete this.onEnterFrame;
   delete acid.onEnterFrame;
   _root.takeClick._visible = true;
   fadeOut();
   char.avatar.completeEvent("steam_beatBoss");
}
function ramDone()
{
   timer = 0;
   resumeGuns();
}
function makeNut(gun)
{
   var _loc2_ = this.attachMovie("Nut","n" + depth,depth++);
   var _loc5_ = RAD_PER_DEG * gun._rotation;
   var _loc6_ = Math.cos(_loc5_);
   var _loc4_ = Math.sin(_loc5_);
   _loc2_._x = gun._x + _loc6_ * gun.loc._x;
   _loc2_._y = gun._y + _loc4_ * gun.loc._x;
   _loc2_.vx = 28 * _loc6_;
   _loc2_.vy = 28 * _loc4_;
   _loc2_._rotation = gun._rotation;
   _loc2_.id = "hit";
   _loc2_.funcName = "enemyHit";
   _loc2_.hitSpin = 0;
   _loc2_.hitVSpeed = -20;
   _loc2_.hitSpeed = Math.abs(_loc2_.vx / 4);
   _loc2_.chooseTarget = mechHit;
   if(Math.abs(_loc2_._rotation) > 90)
   {
      _loc2_._rotation -= 180;
   }
   enemies[_loc2_._name] = _loc2_;
   _loc2_.whackFunction = _loc2_.toxinFunction = nutHit;
   _loc2_.onEnterFrame = moveNut;
}
function mechHit()
{
   if(this == boss && boss.head._currentframe == BossHead.RAM)
   {
      boss.retractHead();
   }
   _root.showSound("ouch",char._x * scaleFactor,(char._y - 100) * scaleFactor,2);
}
function hitBoss()
{
   if(boss.head._currentframe == BossHead.SNARL)
   {
      _root.showSound("splat",boss._x * scaleFactor,boss._y * scaleFactor,2);
      hitCount++;
      if(hitCount >= 3)
      {
         killBoss();
      }
      else
      {
         this.head.doFace(BossHead.HURT);
      }
   }
}
function nutHit()
{
   delete enemies[this._name];
   this.removeMovieClip();
}
function moveNut()
{
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > char._y + 400)
   {
      this.removeMovieClip();
   }
}
function scaleScene()
{
   this._xscale = this._yscale *= scaleFactor;
   _parent._x = 640 - rightLimit;
}
function introPan()
{
   _root.takeClick._visible = true;
   char._xscale = char.charScale;
   savedPanChar = panChar;
   savedPanMax = _root.panMax;
   wait = 0;
   onEnterFrame = function()
   {
      wait++;
      if(wait == 30)
      {
         _root.panMax = 30;
         panChar = boss0;
      }
      else if(wait == 60)
      {
         boss0.head.doFace(BossHead.RAM);
      }
      else if(wait == 120)
      {
         startAcid();
         panChar = acid;
         boss0.head.doFace(BossHead.ANGRY);
      }
      else if(wait == 180)
      {
         panChar = savedPanChar;
         _root.panMax = savedPanMax;
         _root.takeClick._visible = false;
         _root.manualSay(char,"Looks like I found\nthe root of the problem.");
         this.onEnterFrame = gameLoop;
      }
   };
}
function bubble()
{
   this._xscale = this._yscale += this.vy;
   this._y -= this.vy;
   if(this._xscale >= this.tScale)
   {
      this.removeMovieClip();
   }
}
function fadeOut()
{
   function fade()
   {
      this._alpha += 1;
      if(this._alpha >= 70)
      {
         delete this.onEnterFrame;
         char.loadScene("Hibernation2",1738,1068);
      }
   }
   var _loc2_ = this.createEmptyMovieClip("fader",this.getNextHighestDepth());
   _loc2_.beginFill(0,100);
   _loc2_.moveTo(0,0);
   _loc2_.lineTo(rightLimit / scaleFactor,0);
   _loc2_.lineTo(rightLimit / scaleFactor,downLimit / scaleFactor);
   _loc2_.lineTo(0,downLimit / scaleFactor);
   _loc2_.endFill();
   _loc2_._alpha = 0;
   _loc2_.onEnterFrame = fade;
}
function startAcid()
{
   acid.vy = -0.15;
   acid.onEnterFrame = function()
   {
      this._y += acid.vy;
      var _loc3_;
      if(this._y < char._y)
      {
         stopBoss();
         delete this.onEnterFrame;
         delete _root.camera.scene.onEnterFrame;
         _root.popup("SteamWorks/lose.swf");
      }
      else if(this._y - char._y <= 25)
      {
         _loc3_ = this._parent.attachMovie("Bubble","b" + depth,++depth);
         _loc3_._x = char._x - char._width * (-0.5 + Math.random());
         _loc3_._y = char._y;
         _loc3_.vy = 1 + 2 * Math.random();
         _loc3_._xscale = _loc3_._yscale = 5;
         _loc3_.tScale = 20 + 30 * Math.random();
         _loc3_._alpha = 90;
         _loc3_.onEnterFrame = bubble;
      }
   };
}
function bitmapArt(clip, smooth)
{
   var _loc1_ = clip.vectorArt;
   _loc1_._visible = false;
   clip.createEmptyMovieClip("bit",1);
   clip.bit._x = _loc1_._x;
   clip.bit._y = _loc1_._y;
   var _loc3_ = new flash.display.BitmapData(_loc1_._width * scaleFactor,_loc1_._height * scaleFactor,true,16777215);
   _loc3_.draw(_loc1_,new flash.geom.Matrix(scaleFactor,0,0,scaleFactor,0,0));
   clip.bit.attachBitmap(_loc3_,1,null,smooth);
   clip.bit._xscale = clip.bit._yscale /= scaleFactor;
}
function setElevators()
{
   var _loc2_ = 1;
   while(_loc2_ <= 4)
   {
      elev = this["elevator" + _loc2_];
      bitmapArt(elev);
      if(_loc2_ < 4)
      {
         elev.setMask(this["elevatorMask" + _loc2_]);
         elevPlatform = attachMovie("PlatformHit","elevPlatform" + _loc2_,getNextHighestDepth());
         elev.by = elev._y;
         elev.vy = 0;
         elev.ay = 0;
         elev.onEnterFrame = verElevator;
      }
      else
      {
         elevPlatform = attachMovie("PlatformMovingHit2","elevPlatform" + _loc2_,getNextHighestDepth());
         elev.bx = elev._x;
         elev.vx = 0;
         elev.ax = -0.5;
         elev.onEnterFrame = horElevator;
      }
      elev.platform = elevPlatform;
      elev.platform._alpha = 0;
      elev.platform._x = elev._x;
      elev.platform._y = elev._y;
      elev.platform._width = elev._width;
      _loc2_ = _loc2_ + 1;
   }
}
function verElevator()
{
   if(char.currentHit == this.platform)
   {
      this.ay = -0.5;
   }
   else
   {
      this.ay = 1;
   }
   this.vy = 0.9 * (this.vy + this.ay);
   this._y = Math.round(this._y + this.vy);
   if(this._y < this.ty)
   {
      this.vy = 0;
      this._y = this.ty;
   }
   else if(this._y > this.by)
   {
      this.vy = 0;
      this._y = this.by;
   }
   this.platform._y = this._y;
}
function horElevator()
{
   this.vx = 0.9 * (this.vx + this.ax);
   this._x = Math.round(this._x + this.vx);
   if(this._x < this.tx)
   {
      this.vx = 0;
      this._x = this.tx;
      this.ax *= -1;
   }
   else if(this._x > this.bx)
   {
      this.vx = 0;
      this._x = this.bx;
      this.ax *= -1;
   }
   this.platform._x = this._x;
   this.platform.speed = this.vx;
}
function doBitmap()
{
   var _loc2_ = new flash.geom.Matrix(scaleFactor,0,0,scaleFactor,0,0);
   var _loc1_ = new flash.display.BitmapData(rightLimit + leftLimit,upLimit + downLimit,true,16777215);
   _loc1_.draw(bgVector,_loc2_);
   bg.attachBitmap(_loc1_,1);
   bgVector._visible = false;
   bg._xscale = bg._yscale = 100 / scaleFactor;
   bg._x = (- leftLimit) / scaleFactor;
   bg._y = (- upLimit) / scaleFactor;
}
function initChars()
{
   player._x = mech._x = char.avatar.FunBrain_so.data[_root.desc + "xPos"] = 2710;
   player._y = mech._y = char.avatar.FunBrain_so.data[_root.desc + "yPos"] = 2430;
   if(char.avatar.FunBrain_so.data.userData.mechData.mechScene == _root.desc)
   {
      char.avatar.FunBrain_so.data.userData.mechData.mechX = mech._x;
      char.avatar.FunBrain_so.data.userData.mechData.mechY = mech._y;
   }
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadMech();
}
baseGround = 2982;
gravity = 1.5;
var scaleFactor = 0.5;
var useScalePan = true;
leftLimit = sizeGuide._x;
rightLimit = scaleFactor * Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = scaleFactor * Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Steam Boss";
var roomNo = 341;
var RAD_PER_DEG = 0.017453292519943295;
var curBoss;
var boss;
var depth;
var enemies;
var timer;
var hitCount = 0;
var bombs = [b0,b1,b2,b3];
var char = player;
doBitmap();
_root.makeBackdrop();
bd._xscale /= scaleFactor;
bd._yscale /= scaleFactor;
_root.loadSceneChars(0);
