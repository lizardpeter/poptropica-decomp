class BunkerFPS extends MovieClip
{
   var attackFunc;
   var bg;
   var camera;
   var char;
   var chars;
   var colorFlash;
   var darkOverlayCropped;
   var diedFunc;
   var downLimit;
   var hitFunc;
   var leaveFunc;
   var lifeBar;
   var liveZombies;
   var loseText;
   var npcs;
   var onEnterFrame;
   var rightLimit;
   var sharedContent;
   var shells;
   var sizeGuide;
   var timer;
   var world;
   var baseGround = 564;
   var gravity = 1.5;
   var leftLimit = 0;
   var upLimit = 0;
   var roomName = "Bunker FPS";
   var roomNo = 753;
   var playerLife = 20;
   var numZombies = 30;
   function BunkerFPS()
   {
      super();
      this.sizeGuide._visible = false;
      this.rightLimit = Math.round(this.sizeGuide._width) + this.sizeGuide._x;
      this.downLimit = Math.round(this.sizeGuide._height) + this.sizeGuide._y;
      _root.makeBackground();
      this.camera = _root.camera;
   }
   function init()
   {
      var _loc3_;
      var _loc4_ = this.chars.length - 1;
      while(_loc4_ >= 0)
      {
         _loc3_ = this.chars[_loc4_];
         this.sharedContent.makeZombie(_loc3_);
         _loc3_.vPupils = 0;
         _loc3_.zomTimer = 0;
         _loc3_.zombieUpdater.removeMovieClip();
         _loc4_ = _loc4_ - 1;
      }
      this.liveZombies = this.chars.length;
      delete this.char.onEnterFrame;
      this.char._visible = false;
      this.char._x = -1000;
      this.bg.onRollOver = function()
      {
         _root.pointer._visible = false;
      };
      delete this.bg.onPress;
      _root.navBar._visible = false;
      _root.btnPause._visible = false;
      this.initWorld();
      var _loc5_ = this.createEmptyMovieClip("cf",this.getNextHighestDepth());
      this.colorFlash = new ColorFlash(_loc5_);
      this.darkOverlayCropped.swapDepths(this.getNextHighestDepth());
      this.lifeBar.swapDepths(this.getNextHighestDepth());
   }
   function init2()
   {
      this.sharedContent.turnOnFlashlight();
      _root.pointer._visible = false;
      this.camera.onEnterFrame = null;
      delete _root.pan;
      this.world.doStart();
      this.onEnterFrame = this.doUpdate;
   }
   function initWorld()
   {
      this.world = new FPS_World(this,this.rightLimit,this.downLimit,400,-0.8 * this.downLimit,this.baseGround);
      this.world.getCursor().setCreateFunc(mx.utils.Delegate.create(this,this.makeBullet));
      this.world.getCursor().setHitFunc(mx.utils.Delegate.create(this,this.doSplat));
      this.initNpcs();
      this.initStatics();
   }
   function initNpcs()
   {
      var _loc4_;
      var _loc2_;
      var _loc5_;
      var _loc6_ = this.world.getView();
      this.hitFunc = mx.utils.Delegate.create(this,this.npcHit);
      this.diedFunc = mx.utils.Delegate.create(this,this.npcDied);
      this.attackFunc = mx.utils.Delegate.create(this,this.npcAttack);
      this.leaveFunc = mx.utils.Delegate.create(this,this.npcLeave);
      this.npcs = [];
      var _loc3_ = this.chars.length - 1;
      while(_loc3_ >= 0)
      {
         _loc4_ = this.chars[_loc3_];
         _loc4_.Static = true;
         _loc2_ = new FPS_Npc(_loc4_);
         _loc6_.initFromScreen(_loc2_);
         _loc5_ = new FPS_AI(_loc2_);
         _loc2_.setAI(_loc5_);
         _loc2_.addEventListener("onNpcHit",this.hitFunc);
         _loc2_.addEventListener("onNpcDied",this.diedFunc);
         _loc2_.addEventListener("onNpcAttack",this.attackFunc);
         _loc2_.addEventListener("onNpcLeave",this.leaveFunc);
         this.npcs.push(_loc2_);
         this.world.addObject(_loc2_);
         _loc3_ = _loc3_ - 1;
      }
   }
   function initStatics()
   {
      var _loc3_ = 0;
      var _loc2_ = this["obj" + _loc3_];
      var _loc5_;
      var _loc4_;
      var _loc6_ = this.world.getView();
      while(_loc2_ != null)
      {
         _loc5_ = this.attachMovie("BitClip","bit" + _loc3_,this.getNextHighestDepth());
         _loc5_.init(_loc2_,(- _loc2_._width) / 2,- _loc2_._height,true);
         _loc4_ = new FPS_Entity(_loc5_);
         _loc6_.initFromScreen(_loc4_,true);
         this.world.addObject(_loc4_);
         _loc3_ = _loc3_ + 1;
         _loc2_ = this["obj" + _loc3_];
      }
   }
   function doUpdate()
   {
      this.world.doUpdate();
      this.updateCamera();
      this.lifeBar._x = - _root.camera._x + (640 - this.lifeBar._width) / 2;
      this.lifeBar._y = - _root.camera._y + 20;
      var _loc4_;
      var _loc3_ = this.chars.length - 1;
      while(_loc3_ >= 0)
      {
         this.myZombie(this.chars[_loc3_]);
         _loc3_ = _loc3_ - 1;
      }
   }
   function makeBullet(bx, by)
   {
      var _loc3_ = this.getNextHighestDepth();
      var _loc2_ = this.attachMovie("Bullet","bull" + _loc3_,_loc3_);
      _loc2_._rotation = 180 * Math.random();
      _loc2_._x = bx - 4 + 8 * Math.random();
      _loc2_._y = by - 3 + 6 * Math.random();
      return _loc2_;
   }
   function doSplat(bullet)
   {
      var _loc5_ = bullet.getDepth();
      while(this.getInstanceAtDepth(_loc5_ = _loc5_ - 1) != null)
      {
      }
      var _loc4_ = this.createEmptyMovieClip("splat" + _loc5_,_loc5_);
      _loc4_._x = bullet._x;
      _loc4_._y = bullet._y;
      _loc4_._xscale = _loc4_._yscale = bullet._xscale;
      var _loc0_;
      var _loc6_ = _loc4_.shells = [];
      var _loc2_;
      var _loc3_ = 0;
      while(_loc3_ < 3)
      {
         _loc2_ = _loc4_.attachMovie("BulletShell","bs" + _loc3_,_loc3_);
         _loc2_._x = -2 + 4 * Math.random();
         _loc2_._y = -2 + 4 * Math.random();
         _loc2_.vx = -12 + 24 * Math.random();
         _loc2_.vy = -12 + 24 * Math.random();
         _loc6_.push(_loc2_);
         _loc3_ = _loc3_ + 1;
      }
      _loc4_.onEnterFrame = this.updateSplat;
   }
   function updateSplat()
   {
      var _loc4_ = this.shells;
      var _loc2_;
      var _loc3_ = _loc4_.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = _loc4_[_loc3_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         _loc2_._xscale = _loc2_._yscale -= 6;
         _loc3_ = _loc3_ - 1;
      }
      if(_loc2_._xscale <= 4)
      {
         delete this.onEnterFrame;
         this.removeMovieClip();
      }
   }
   function npcDied(e)
   {
      var _loc3_ = e.target;
      var _loc2_ = _loc3_.getClip();
      var _loc4_ = _loc3_.getAI();
      _loc2_.avatar.head.eyes.zombieEyes.removeMovieClip();
      _loc2_.avatar.mouthFrame = _loc2_.avatar.getRandomPart("mouth",_loc2_.avatar.gender != 1 ? "girl" : "boy","norm");
      _loc2_.avatar.head.mouth.gotoAndStop(_loc2_.avatar.mouthFrame);
      _loc2_.maxSpeed = _loc2_.walkMaxSpeed = 8;
      _loc4_.setState(FPS_AI.LEAVE);
      this.makeHuman(_loc3_);
      this.numZombies--;
      this.liveZombies--;
      if(this.numZombies <= 0)
      {
         this.startWin();
      }
   }
   function npcLeave(e)
   {
      if(this.numZombies <= this.liveZombies)
      {
         e.target.getClip()._visible = false;
         return undefined;
      }
      this.liveZombies++;
      var _loc2_ = this.getNextHighestDepth();
      var _loc3_ = this.createEmptyMovieClip("ldr" + _loc2_,_loc2_);
      var _loc5_ = new CharLoader(e.target,_loc3_,mx.utils.Delegate.create(this,this.npcReloaded));
   }
   function npcReloaded(npc)
   {
      var _loc3_ = npc.getClip();
      this.sharedContent.makeZombie(_loc3_);
      _loc3_.zombieUpdater.removeMovieClip();
      _loc3_.vPupils = 0;
      _loc3_.zomTimer = 0;
      var _loc5_;
      var _loc6_ = this.world.getBounds().zmax * (0.8 + 0.2 * Math.random());
      var _loc4_;
      if(- _root.camera._x + 320 > this.rightLimit / 2)
      {
         _loc5_ = Math.random() * (- _root.camera._x) - 160;
      }
      else
      {
         _loc4_ = - _root.camera._x + 640;
         _loc5_ = _loc4_ + Math.random() * (this.rightLimit - _loc4_) + 160;
      }
      npc.doReset(_loc5_,0,_loc6_);
      npc.getAI().setState(FPS_AI.ENTER);
   }
   function npcHit(e)
   {
      e.target.getClip().angryTime = 60;
   }
   function npcAttack(e)
   {
      e.getClip().angryTime = 10;
      this.playerLife--;
      this.colorFlash.doFlash();
      if(this.playerLife <= 0)
      {
         this.stopEvents();
         this.timer = 0;
         this.onEnterFrame = this.waitLose;
      }
      this.lifeBar.update(100 * (1 - this.playerLife / 20));
   }
   function startWin()
   {
      this.stopEvents();
      this.char.avatar.completeEvent("zombie_beatBunkerFPS");
      this.timer = 0;
      this.onEnterFrame = this.waitEnd;
   }
   function makeHuman(npc)
   {
      var _loc2_ = this.getNextHighestDepth();
      var _loc3_ = this.createEmptyMovieClip("efx" + _loc2_,_loc2_);
      var _loc4_ = new NpcEffect(_loc3_);
      _loc4_.humanize(npc.getClip());
   }
   function updateCamera()
   {
      var _loc3_ = - this._xmouse + 320;
      var _loc2_ = - this._ymouse + 240;
      if(_loc3_ > 0)
      {
         _loc3_ = 0;
      }
      else if(_loc3_ < 640 - this.rightLimit)
      {
         _loc3_ = 640 - this.rightLimit;
      }
      this.camera._x += (_loc3_ - this.camera._x) / 10;
      if(_loc2_ > 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ < 480 - this.downLimit)
      {
         _loc2_ = 480 - this.downLimit;
      }
      this.camera._y += (_loc2_ - this.camera._y) / 10;
   }
   function findChars()
   {
      var _loc3_ = 1;
      var _loc2_ = this["char" + _loc3_];
      this.chars = [];
      do
      {
         this.chars.push(_loc2_);
         _loc3_ = _loc3_ + 1;
         _loc2_ = this["char" + _loc3_];
      }
      while(_loc2_ != null);
   }
   function stopEvents()
   {
      var _loc2_;
      var _loc3_ = this.npcs.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.npcs[_loc3_];
         _loc2_.removeEventListener("onNpcHit",this.hitFunc);
         _loc2_.removeEventListener("onNpcDied",this.diedFunc);
         _loc2_.removeEventListener("onNpcAttack",this.attackFunc);
         _loc2_.removeEventListener("onNpcLeave",this.leaveFunc);
         _loc3_ = _loc3_ - 1;
      }
   }
   function doQuit()
   {
      this.char.loadScene("RomerosBunker");
   }
   function doRetry()
   {
      this.char.loadScene("BunkerFPS");
   }
   function waitLose()
   {
      this.doUpdate();
      if(this.timer++ >= 60)
      {
         delete this.bg.onRollOver;
         _root.pointer._visible = true;
         delete this.onEnterFrame;
         this.loseText = "You\'re berried in zombies! Spray them with the antidote and cure them before they reach you.";
         _root.popup("Zombie/loseScreen.swf",true,false,true);
      }
   }
   function waitEnd()
   {
      this.doUpdate();
      if(this.timer++ >= 120)
      {
         delete this.onEnterFrame;
         this.char.loadScene("RomerosBunker");
      }
   }
   function sharedContentLoaded()
   {
      this.findChars();
      _root.loadSceneChars(this.chars.length);
   }
   function initChars()
   {
      this.char.createBackPlayer();
      this.char.avatar.nextFrame();
      this.char._visible = false;
      var _loc4_;
      var _loc3_ = this.chars.length - 1;
      while(_loc3_ >= 0)
      {
         _loc4_ = this.chars[_loc3_];
         _loc4_.createNPC(0,0,0,0,"random",undefined,"both");
         _loc4_.avatar.nextFrame();
         _loc3_ = _loc3_ - 1;
      }
      _root.nextFrame();
   }
   function myZombie(zom)
   {
      var _loc2_ = zom.avatar;
      var _loc4_ = Math.sin(zom.zomTimer);
      if(zom.angryTime > 0)
      {
         zom.angryTime--;
         zom.vPupils = 30;
         zom.zomTimer += 0.5;
         _loc2_.hand1._x += (20 - _loc2_.hand1._x) / 4;
         _loc2_.hand1._y += (-90 - _loc2_.hand1._y) / 4;
         _loc2_.hand2._x += (-60 - _loc2_.hand2._x) / 4;
         _loc2_.hand2._y += (-90 - _loc2_.hand2._y) / 4;
         _loc2_.head.vy += 20;
      }
      else
      {
         zom.vPupils = 4;
         zom.zomTimer += 0.1;
         _loc2_.hand1._x += (-50 - _loc2_.hand1._x) / 4;
         _loc2_.hand1._y += (-15 + 5 * _loc4_ - _loc2_.hand1._y) / 4;
         _loc2_.hand2._x += (-80 - _loc2_.hand2._x) / 4;
         _loc2_.hand2._y += (-15 - 5 * _loc4_ - _loc2_.hand2._y) / 4;
      }
      _loc2_.head._rotation = 5 * _loc4_;
      _loc2_.hair._rotation = 5 * _loc4_;
      _loc2_.head.mouth._yscale = 50 * _loc4_ + 100;
      _loc2_.head.eyes.zombieEyes.pupil1._rotation += zom.vPupils;
      _loc2_.head.eyes.zombieEyes.pupil2._rotation += - zom.vPupils;
      this.moveFoot(_loc2_.foot1);
      this.moveFoot(_loc2_.foot2);
   }
   function moveFoot(footClip)
   {
      footClip.savedEnterFrame();
      if(Math.cos(footClip.t) > 0)
      {
         footClip.vr = -0.1;
      }
      else
      {
         footClip.vr = -0.35;
      }
      footClip.t += footClip.vr;
      footClip._x = footClip.bx + (36 + Math.abs(footClip.char.speed)) * Math.cos(footClip.t);
      footClip._y = footClip.by + (36 + Math.abs(footClip.char.speed)) * Math.sin(footClip.t);
      if(footClip._y > footClip.by)
      {
         footClip._y = footClip.by;
      }
      footClip._rotation = (footClip._y - footClip.by) * 3;
   }
}
