class Carrots extends MovieClip
{
   var attackFunc;
   var bg;
   var bgVector;
   var btnClose;
   var bulletMgr;
   var camera;
   var char;
   var chars;
   var closeVector;
   var colorFlash;
   var diedFunc;
   var downLimit;
   var hitFunc;
   var introCtrl;
   var lifeBar;
   var loadScreen;
   var npcs;
   var onEnterFrame;
   var pixBar;
   var pixClips;
   var pixer;
   var rightLimit;
   var scoreClip;
   var scoreMgr;
   var sinkFunc;
   var sizeGuide;
   var timer;
   var world;
   var baseGround = 560;
   var gravity = 1.5;
   var leftLimit = 0;
   var upLimit = 0;
   var roomName = "NightOfCarrots";
   var roomNo = 747;
   var playerLife = 20;
   var pixSize = 3.2;
   var maxActive = 2;
   function Carrots()
   {
      super();
      this.sinkFunc = mx.utils.Delegate.create(this,this.npcSunk);
      this.sizeGuide._visible = false;
      this.rightLimit = Math.round(this.sizeGuide._width);
      this.downLimit = Math.round(this.sizeGuide._height);
      this.pixer = new Pixer(this.pixSize);
      this.pixer.pixelate(this.bgVector,this.bg,false,this.rightLimit,this.downLimit,0,0);
      this.bg._x = this.bg._y = 0;
      this.bgVector.swapDepths(this.bg);
      this.bgVector.removeMovieClip();
      this.camera = _root.camera;
      this.bulletMgr = new BulletMgr(this,this.pixer);
      this.findChars();
      _root.loadSceneChars(this.chars.length);
   }
   function init()
   {
      delete this.char.onEnterFrame;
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
      this.lifeBar.swapDepths(this.getNextHighestDepth());
      this.pixBar = new PixClip(this.lifeBar,this.createEmptyMovieClip("pixBar",this.getNextHighestDepth()),this.pixSize,this.lifeBar._width,this.lifeBar._height,true);
      var _loc4_ = this.closeVector;
      this.btnClose = this.createEmptyMovieClip("btnClose",this.getNextHighestDepth());
      this.pixer.pixelate(_loc4_,this.btnClose,true,_loc4_._width + 2,null,1,null,true);
      var _loc3_ = this.world.getCursor().getDepth();
      while(this.getInstanceAtDepth(_loc3_ = _loc3_ - 1) != null)
      {
      }
      this.btnClose.swapDepths(_loc3_);
      this.btnClose.onRelease = mx.utils.Delegate.create(this,this.endGame);
      this.introCtrl = new IntroCtrl(this,this.pixer);
   }
   function init2()
   {
      this.introCtrl.doLoad();
      this.loadScreen._visible = false;
      this.camera._x = this.camera._y = 0;
      _root.pointer._visible = false;
      this.camera.onEnterFrame = null;
      delete _root.pan;
   }
   function introDone()
   {
      this.scoreMgr = new ScoreMgr(this.scoreClip,this.pixSize);
      var _loc2_ = 0;
      while(_loc2_ < this.maxActive)
      {
         this.npcReloaded(this.npcs[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      this.world.doStart();
      this.onEnterFrame = this.doUpdate;
      delete this.pixer;
   }
   function initWorld()
   {
      this.world = new FPS_World(this,this.rightLimit,this.downLimit,400,-0.6 * this.downLimit,this.baseGround);
      var _loc2_ = this.world.getCursor();
      _loc2_.setHitFunc(mx.utils.Delegate.create(this.bulletMgr,this.bulletMgr.makeSplat));
      _loc2_.setCreateFunc(mx.utils.Delegate.create(this.bulletMgr,this.bulletMgr.makeBullet));
      this.pixer.pixelate(_loc2_.vector,_loc2_.createEmptyMovieClip("bitCursor",1),true,_loc2_._width,_loc2_._height,0,0,true);
      this.initNpcs();
      this.initStatics();
      this.initScenery();
   }
   function initNpcs()
   {
      var _loc3_;
      var _loc2_;
      var _loc6_;
      var _loc7_ = this.world.getView();
      this.diedFunc = mx.utils.Delegate.create(this,this.npcDied);
      this.attackFunc = mx.utils.Delegate.create(this,this.npcAttack);
      this.npcs = [];
      this.pixClips = [];
      var _loc5_;
      var _loc4_ = this.chars.length - 1;
      while(_loc4_ >= 0)
      {
         _loc3_ = this.chars[_loc4_];
         _loc3_.Static = true;
         _loc3_.maxSpeed = _loc3_.walkMaxSpeed = _loc3_.runMaxSpeed = 6;
         _loc2_ = new FPS_Npc(_loc3_);
         _loc2_.setBaseScale(2.4);
         _loc7_.initFromScreen(_loc2_);
         _loc6_ = new FPS_AI(_loc2_,FPS_AI.PAUSE);
         _loc2_.setAI(_loc6_);
         _loc2_.setHitType(0);
         _loc2_.addEventListener("onNpcDied",this.diedFunc);
         _loc2_.addEventListener("onNpcAttack",this.attackFunc);
         _loc5_ = new PixClip(_loc3_,this.createEmptyMovieClip("npcPix" + _loc4_,this.getNextHighestDepth()),this.pixSize,360,500,true,180,500);
         _loc3_.pixClip = _loc5_;
         this.pixClips.push(_loc5_);
         _loc5_.setActive(false);
         this.npcs.push(_loc2_);
         this.world.addObject(_loc2_);
         _loc4_ = _loc4_ - 1;
      }
   }
   function initStatics()
   {
      var _loc4_ = 0;
      var _loc2_ = this["obj" + _loc4_];
      var _loc3_;
      var _loc5_;
      var _loc6_ = this.world.getView();
      while(_loc2_ != null)
      {
         _loc3_ = this.createEmptyMovieClip("bit" + _loc4_,this.getNextHighestDepth());
         _loc3_.vector = _loc3_.createEmptyMovieClip("vector",1);
         _loc3_._x = _loc2_._x;
         _loc3_._y = _loc2_._y;
         this.pixer.pixelate(_loc2_,_loc3_.vector,true,_loc2_._width,_loc2_._height,_loc2_._width / 2,_loc2_._height);
         _loc3_.vector._x = (- _loc2_._width) / 2;
         _loc3_.vector._y = - _loc2_._height;
         _loc2_.swapDepths(_loc3_);
         _loc2_.removeMovieClip();
         _loc5_ = new FPS_Entity(_loc3_);
         _loc6_.initFromScreen(_loc5_,true);
         this.world.addObject(_loc5_);
         _loc4_ = _loc4_ + 1;
         _loc2_ = this["obj" + _loc4_];
      }
   }
   function initScenery()
   {
      var _loc4_ = 0;
      var _loc2_ = this["prop" + _loc4_];
      var _loc3_;
      var _loc5_;
      var _loc6_ = this.world.getView();
      while(_loc2_ != null)
      {
         _loc3_ = this.createEmptyMovieClip("propBit" + _loc4_,this.getNextHighestDepth());
         _loc3_.vector = _loc3_.createEmptyMovieClip("vector",1);
         _loc3_._x = _loc2_._x;
         _loc3_._y = _loc2_._y;
         this.pixer.pixelate(_loc2_,_loc3_.vector,true,_loc2_._width,_loc2_._height,_loc2_._width / 2,_loc2_._height);
         _loc3_.vector._x = (- _loc2_._width) / 2;
         _loc3_.vector._y = - _loc3_.vector._height;
         _loc2_.swapDepths(_loc3_);
         _loc2_.removeMovieClip();
         _loc5_ = new FPS_Entity(_loc3_);
         _loc6_.initFromScreen(_loc5_,true);
         _loc4_ = _loc4_ + 1;
         _loc2_ = this["prop" + _loc4_];
      }
   }
   function doUpdate()
   {
      this.world.doUpdate();
      this.updateCamera();
      this.scoreClip._x = - _root.camera._x + 10;
      this.scoreClip._y = - _root.camera._y + 16;
      this.scoreMgr.updatePos();
      this.btnClose._x = - _root.camera._x + 640 - this.btnClose._width - 20;
      this.btnClose._y = this.scoreClip._y;
      this.lifeBar._x = this.btnClose._x - this.btnClose._width - this.lifeBar._width - 52;
      this.lifeBar._y = this.scoreClip._y - 6;
      this.pixBar.updatePos();
      this.updatePix();
   }
   function updatePix()
   {
      var _loc4_;
      var _loc3_;
      var _loc5_ = this.pixClips.length - 1;
      while(_loc5_ >= 0)
      {
         _loc4_ = this.pixClips[_loc5_];
         _loc3_ = _loc4_.getSrc();
         if(_loc4_.active != false)
         {
            if(_loc3_._x + _loc3_._width / 2 < - _root.camera._x || _loc3_._x - _loc3_._width / 2 > - _root.camera._x + 640)
            {
               _loc4_.hide();
            }
            else
            {
               _loc4_.update();
            }
         }
         _loc5_ = _loc5_ - 1;
      }
   }
   function removePix(src)
   {
      var _loc2_ = this.pixClips.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.pixClips[_loc2_].getSrc() == src)
         {
            this.pixClips[_loc2_].doDelete();
            this.pixClips[_loc2_] = this.pixClips[this.pixClips.length - 1];
            this.pixClips.pop();
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function getPixClip(src)
   {
      if(src.pixClip != null)
      {
         return src.pixClip;
      }
      var _loc2_ = this.pixClips.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.pixClips[_loc2_].getSrc() == src)
         {
            src.pixClip = this.pixClips[_loc2_];
            return src.pixClip;
         }
         _loc2_ = _loc2_ - 1;
      }
      return null;
   }
   function npcDied(e)
   {
      var _loc4_ = e.target;
      var _loc6_ = _loc4_.getAI();
      var _loc2_ = _loc4_.getClip();
      var _loc5_ = this.getPixClip(_loc2_);
      _loc5_.setLock(true);
      var _loc3_ = _loc5_.getDest();
      if(_loc3_.sinker == null)
      {
         _loc3_.sinker = new Sinker(_loc4_,_loc3_);
      }
      _loc3_.sinker.sink(this.sinkFunc);
      _loc6_.setState(FPS_AI.PAUSE);
      _loc2_.targetX = _loc2_._x;
      _loc2_.speed = 0;
      this.scoreMgr.update(10);
      if(this.scoreMgr.getScore() > 10 * (this.maxActive * (this.maxActive + 2)))
      {
         if(this.maxActive < 6)
         {
            this.npcReloaded(this.npcs[this.maxActive]);
            this.maxActive++;
         }
      }
   }
   function npcSunk(npc)
   {
      var _loc3_ = npc.getClip();
      var _loc5_ = this.getPixClip(_loc3_);
      _loc5_.setActive(false);
      var _loc2_ = this.getNextHighestDepth();
      var _loc4_ = this.createEmptyMovieClip("ldr" + _loc2_,_loc2_);
      var _loc6_ = new CharLoader(npc,_loc4_,mx.utils.Delegate.create(this,this.npcReloaded));
   }
   function npcReloaded(npc)
   {
      var _loc4_ = npc.getClip();
      _loc4_._visible = false;
      var _loc7_ = 40 + Math.random() * (this.rightLimit - 40);
      var _loc6_ = this.world.getBounds().zmax * (0.8 + 0.2 * Math.random());
      npc.doReset(_loc7_,0,_loc6_);
      this.world.getView().display(npc);
      var _loc3_ = this.getPixClip(_loc4_);
      _loc3_.setLock(true);
      _loc3_.setActive(true);
      var _loc2_ = _loc3_.getDest();
      if(_loc2_.sinker == null)
      {
         _loc2_.sinker = new Sinker(npc,_loc2_);
      }
      _loc2_.sinker.rise(mx.utils.Delegate.create(this,this.resumeNpc));
   }
   function resumeNpc(npc)
   {
      var _loc2_ = this.getPixClip(npc.getClip());
      var _loc3_ = _loc2_.getDest();
      _loc3_.sinker.doDelete();
      delete _loc3_.sinker;
      _loc2_.setLock(false);
      npc.getAI().setState(FPS_AI.AMBLE);
   }
   function npcAttack(e)
   {
      this.playerLife--;
      this.colorFlash.doFlash();
      var _loc3_;
      var _loc4_;
      if(this.playerLife <= 0)
      {
         this.stopEvents();
         this.timer = 0;
         this.world.doStop();
         _loc3_ = this.attachMovie("LoseScreen","loseScreen",this.getNextHighestDepth());
         _loc3_._x = - _root.camera._x;
         _loc3_._y = - _root.camera._y;
         _loc4_ = this.createEmptyMovieClip("losePix",this.getNextHighestDepth());
         _loc3_.init(this.scoreMgr.getScore(),_loc4_,this.pixSize);
         delete this.onEnterFrame;
      }
      this.lifeBar.update(100 * (1 - this.playerLife / 20));
      this.pixBar.update();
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
      if(this.camera._x < 640 - this.rightLimit)
      {
         this.camera._x = 640 - this.rightLimit;
      }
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
      var _loc3_;
      var _loc2_ = this.npcs.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.npcs[_loc2_];
         _loc3_.removeEventListener("onNpcHit",this.hitFunc);
         _loc3_.removeEventListener("onNpcDied",this.diedFunc);
         _loc3_.removeEventListener("onNpcAttack",this.attackFunc);
         _loc2_ = _loc2_ - 1;
      }
   }
   function endGame()
   {
      this.char.loadScene("GamerApartment",1700,540);
   }
   function initChars()
   {
      this.char.createBackPlayer();
      this.char.avatar.nextFrame();
      this.char._visible = false;
      var _loc3_;
      var _loc5_;
      var _loc4_ = this.chars.length - 1;
      while(_loc4_ >= 0)
      {
         _loc3_ = this.chars[_loc4_];
         _loc5_ = Math.random();
         if(_loc5_ < 0.333)
         {
            _loc3_.createNPC(0,0,0,0,"specific",0,1,16506827,10971664,1,1,1,"z_evilcarrot",1,"pdaisy","pfootball1",1,1,1,1);
         }
         else if(_loc5_ < 0.666)
         {
            _loc3_.createNPC(0,0,0,0,"specific",0,1,16506827,10971664,1,1,1,"z_eviltomato",1,"pdaisy","pfootball1",1,1,1,1);
         }
         else
         {
            _loc3_.createNPC(0,0,0,0,"specific",0,1,16506827,10971664,1,1,1,"z_evilradish",1,"pdaisy","pfootball1",1,1,1,1);
            _loc3_.avatar.neck._y += 70;
         }
         _loc3_.avatar.nextFrame();
         _loc4_ = _loc4_ - 1;
      }
      _root.nextFrame();
   }
}
