class SoundStageChase extends BacklotScene
{
   var actor;
   var badGuy;
   var bgScroller;
   var btnBuffalo;
   var btnDonkey;
   var btnTornado;
   var char;
   var characterManager;
   var conveyer;
   var curObstacle;
   var depthMgr;
   var doneFunc;
   var donkey;
   var isWrong;
   var lastObstacleTime;
   var nextObstacle;
   var npc1;
   var npc2;
   var npcMaxX;
   var npcMinX;
   var npcRunX;
   var obstaclesTotal;
   var requestedObstacle;
   var rightLimit;
   var scareFunc;
   var scene;
   var sceneContainer;
   var stagePlat;
   var stageSpeed;
   var time;
   var tornado;
   var trainCtrl;
   var wrongCount;
   var DEG_PER_RAD = 57.29577951308232;
   var RAD_PER_DEG = 0.017453292519943295;
   var NONE = 0;
   var BUFFALO = 1;
   var TORNADO = 2;
   var DONKEY = 3;
   var MIN_OBSTACLE_RATE = 0.005555555555555556;
   var TRAIN_TIME = 900;
   var maxStageSpeed = 14;
   function SoundStageChase(cam, base)
   {
      super(cam,base);
      this.scene = cam.scene;
      this.donkey = this.scene.donkey;
      this.tornado = this.scene.tornado;
      this.stageSpeed = 0;
      this.conveyer = this.scene.conveyer;
      this.npcMinX = this.conveyer._x - 0.4 * this.conveyer._width;
      this.npcMaxX = this.conveyer._x + 0.4 * this.conveyer._width;
      this.npcRunX = this.conveyer._x;
      this.donkey.scareFunc = this.tornado.scareFunc = this.scareFunc = mx.utils.Delegate.create(this,this.doScare);
      this.donkey.doneFunc = this.tornado.doneFunc = this.doneFunc = mx.utils.Delegate.create(this,this.obstacleDone);
      this.depthMgr = new DepthMgr(this.scene);
      this.stagePlat = this.scene.stagePlat;
      this.initPlat(this.stagePlat);
      this.initBtns();
      _root.navBar._visible = false;
      this.scene.trainClip.swapDepths(this.depthMgr.TRAIN_DEPTH);
      this.scene.midVector.swapDepths(this.depthMgr.MID_DEPTH);
      _root.convertToBitmap(this.scene.midVector,true);
   }
   function create()
   {
      super.create();
      var _loc3_ = super.sceneContainer.sizeGuide;
      super.baseGround = 544;
      super.gravity = 1.5;
      super.leftLimit = 0;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = 0;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "SoundStage3Chase";
      super.roomNo = 793;
      this.sceneContainer.sizeGuide._visible = false;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      super.characterManager.addPlayer(super.sceneContainer.char);
      this.characterManager.addNpc(this.sceneContainer.char1,new entity.character.NpcLook(1,16441545,10066329,"casual",16,"shadow1b",1,"wwannouncer","mttwain","mttwain",1,1,"wwmarshal","wwmarshal"),[0,0,0,0]);
      this.characterManager.addNpc(this.sceneContainer.char2,new entity.character.NpcLook(1,16506827,4536617,2,135,"rowboatman",1,"bl_villain","bartenderpub","mttownie02",1,1,1,"wwyounggun"),[0,0,0,0]);
      super.characterManager.load();
   }
   function init()
   {
      this.bgScroller = this.scene.stageBackdrop.bgScroller;
      this.bgScroller.init(this.bgScroller.vector,false);
      this.donkey.init(this.npc2);
      this.conveyer.init();
      this.actor = new ActorNpc(this.npc1,this.stagePlat);
   }
   function init2()
   {
      this.killEnterFrames();
      this.scene.panChar = this.npc1;
      this.time = 1;
      this.obstaclesTotal = 0;
      var _loc3_ = this.scene.attachMovie("Clapboard","clapboard",this.scene.getNextHighestDepth());
      _loc3_._x = this.scene.rightLimit / 2;
      _loc3_._y = this.scene.downLimit / 2;
      _loc3_.init(3,mx.utils.Delegate.create(this,this.sayAction));
      _loc3_.animateIn();
      var _loc4_ = _root.pointer;
      this.scene.bg.onRollOver = mx.utils.Delegate.create(this,this.usePointerArrow);
      delete this.scene.bg.onPress;
   }
   function sayAction()
   {
      this.scene.clapboard.removeMovieClip();
      this.char.sayFunction = mx.utils.Delegate.create(this,this.startGame);
      _root.manualSay(this.char,"and... Action!");
   }
   function startGame()
   {
      delete this.char.sayFunction;
      this.lastObstacleTime = 0;
      this.wrongCount = 0;
      this.requestedObstacle = this.NONE;
      this.nextObstacle = this.NONE;
      this.actor.run();
      this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.update);
      this.enableBtns();
   }
   function update()
   {
      if(this.stageSpeed < this.maxStageSpeed)
      {
         this.stageSpeed += 0.75;
      }
      if(this.curObstacle != null)
      {
         this.time++;
         this.curObstacle.update();
         if(this.requestedObstacle == this.NONE)
         {
            this.lastObstacleTime++;
         }
      }
      else
      {
         this.lastObstacleTime++;
         if(this.requestedObstacle == this.NONE)
         {
            if(this.time++ > this.TRAIN_TIME)
            {
               this.doTrain();
            }
            else if(this.lastObstacleTime > 90)
            {
               this.cueNextObstacle();
            }
         }
         else if(this.lastObstacleTime > 120)
         {
            this.sayWaiting();
         }
      }
      this.conveyer.update(- this.stageSpeed);
      this.bgScroller.update(- this.stageSpeed);
      var _loc2_ = this.conveyer._x - this.npcRunX;
      if(Math.abs(_loc2_) < 1)
      {
         this.npcRunX = this.conveyer._x;
      }
      else if(_loc2_ > 0)
      {
         this.npcRunX += 0.25;
      }
      else
      {
         this.npcRunX -= 0.25;
      }
      this.actor.setTargetX(this.npcRunX);
      this.actor.update();
   }
   function trainLoop()
   {
      this.time++;
      if(this.trainCtrl.noMoreCars == true)
      {
         if(Math.abs(this.trainCtrl.vx) < 2)
         {
            this.npc2.avatar.gotoAndPlay("stand");
            _root.coordinate(this.npc1);
            this.npc1.sayFunction = mx.utils.Delegate.create(this,this.sayNoLikey);
            _root.manualSay(this.npc1,"It\'s the end\nof the line for you\nBlack Bandit!");
            this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.pushLoop);
         }
         else if(this.badGuy.curState != ActorNpc.WALKING && Math.abs(this.trainCtrl.vx) < 6)
         {
            this.actor.walkTo(this.npc2._x - 60);
            this.badGuy.walk();
         }
      }
      else if(this.time >= 120)
      {
         this.trainCtrl.stopTrain(this.npc2._x);
      }
      this.conveyer.update(- this.stageSpeed);
      this.bgScroller.update(- this.stageSpeed);
      this.actor.update();
      this.badGuy.update();
      this.trainCtrl.update();
   }
   function pushLoop()
   {
      _root.coordinate(this.npc1);
      this.conveyer.update(- this.stageSpeed);
      this.bgScroller.update(- this.stageSpeed);
      this.actor.update();
      this.badGuy.update();
      this.trainCtrl.update();
   }
   function sayNoLikey()
   {
      _root.coordinate(this.npc2);
      this.npc2.sayFunction = mx.utils.Delegate.create(this,this.doPush);
      _root.manualSay(this.npc2,"Me no likey!");
   }
   function doPush()
   {
      this.npc1.avatar.gotoAndPlay("attack");
      this.time = 1;
      this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.winLoop);
      this.char.avatar.completeEvent("backlot_didWesternFilm");
   }
   function finalWin()
   {
      delete this.scene.onEnterFrame;
      this.char.loadScene("Soundstage3",1159,970);
   }
   function winLoop()
   {
      this.conveyer.update(- this.stageSpeed);
      this.bgScroller.update(- this.stageSpeed);
      if(this.time++ == 40)
      {
         this.char.sayFunction = mx.utils.Delegate.create(this,this.finalWin);
         _root.manualSay(this.char,"That\'s great! Print it!");
      }
      else if(this.time == 36)
      {
         this.npc1.avatar.gotoAndPlay("proud");
      }
      else if(this.time == 10)
      {
         this.badGuy.fall();
      }
   }
   function doScare()
   {
      if(this.isWrong == true)
      {
         this.isWrong = false;
         this.sayWrong();
      }
      this.npcRunX -= 30;
      this.actor.scare();
   }
   function doTiredLose()
   {
      this.scene.loseText = "Your star couldn\'t handle the action.";
      this.npc1.sayFunction = mx.utils.Delegate.create(this,this.endGame);
      _root.coordinate(this.npc1);
      _root.manualSay(this.npc1,"I\'m getting too\nold for this stuff.");
      this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.loseLoop);
      this.time = 0;
      this.actor.doTired();
   }
   function doBoringLose()
   {
      this.scene.loseText = "Your movie didn\'t make the cut.";
      this.char.sayFunction = mx.utils.Delegate.create(this,this.endGame);
      _root.manualSay(this.char,"CUT! We need more\naction!");
      this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.loseLoop);
      this.time = 0;
      this.actor.doMad();
   }
   function doScriptLose()
   {
      this.scene.loseText = "Your movie didn\'t make the cut.";
      this.char.sayFunction = mx.utils.Delegate.create(this,this.endGame);
      _root.manualSay(this.char,"CUT! This whole\nscene is a disaster!");
      this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.loseLoop);
      this.time = 0;
      this.actor.doMad();
   }
   function doRetry()
   {
      this.char.loadScene("Soundstage3Chase",this.char._x,this.char._y);
   }
   function doQuit()
   {
      this.char.loadScene("Soundstage3",1159,970);
   }
   function endGame()
   {
      this.scene.doRetry = mx.utils.Delegate.create(this,this.doRetry);
      this.scene.doQuit = mx.utils.Delegate.create(this,this.doQuit);
      _root.popup("loseScreen.swf");
      delete this.scene.onEnterFrame;
   }
   function loseLoop()
   {
      if(this.stageSpeed > 0)
      {
         this.stageSpeed -= 1.5;
         if(this.stageSpeed < 0)
         {
            this.stageSpeed = 0;
         }
         this.conveyer.update(- this.stageSpeed);
         this.bgScroller.update(- this.stageSpeed);
      }
      if(this.time++ == 31)
      {
         delete this.scene.onEnterFrame;
      }
      this.actor.dieUpdate();
   }
   function doTrain()
   {
      this.disableBtns();
      var _loc2_ = this.scene.createEmptyMovieClip("train",this.scene.getNextHighestDepth());
      this.curObstacle = this.trainCtrl = new TrainCtrl(_loc2_,this.scene.trainClip,this.actor);
      var _loc3_ = this.trainCtrl.getBackCar();
      this.npc2._x = _loc2_._x + _loc3_._x + _loc3_._width / 2;
      this.npc2._y = this.stagePlat._y;
      this.npc2.avatar.leg2._visible = true;
      this.npc2.avatar.foot2._visible = true;
      this.badGuy = new ActorNpc(this.npc2,this.stagePlat);
      this.badGuy.setTargetX(this.conveyer._x + 120);
      this.badGuy.run();
      this.actor.setTargetX(this.conveyer._x - 100);
      this.time = 0;
      this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.trainLoop);
   }
   function doTornado()
   {
      this.disableBtns();
      this.scene.fan.moveIn();
      this.tornado._x = this.npc1._x + this.tornado._width * (-0.8 + 1 * Math.random());
      this.btnTornado.gotoAndStop(2);
      this.tornado.doStart();
      this.curObstacle = this.tornado;
      this.lastObstacleTime = 0;
      if(this.requestedObstacle != this.NONE && this.requestedObstacle != this.TORNADO)
      {
         this.isWrong = true;
      }
      else
      {
         this.isWrong = false;
         this.requestedObstacle = 0;
      }
      var _loc2_ = Math.round(2 * Math.random());
      while(_loc2_ >= 0)
      {
         this.doTumbleweed();
         _loc2_ = _loc2_ - 1;
      }
   }
   function doDonkey()
   {
      this.disableBtns();
      this.donkey._x = this.npc1._x + this.donkey._width * (-0.25 + 1.5 * Math.random());
      this.donkey.doStart();
      this.curObstacle = this.donkey;
      this.lastObstacleTime = 0;
      if(this.requestedObstacle != this.NONE && this.requestedObstacle != this.DONKEY)
      {
         this.isWrong = true;
      }
      else
      {
         this.isWrong = false;
         this.requestedObstacle = 0;
      }
   }
   function doBuffalo()
   {
      this.disableBtns();
      var _loc2_ = this.makeBuffalo();
      _loc2_.scareFunc = this.scareFunc;
      _loc2_.doneFunc = this.doneFunc;
      _loc2_.doStart(this.stagePlat,this.actor);
      this.curObstacle = _loc2_;
      this.lastObstacleTime = 0;
      if(this.requestedObstacle != this.NONE && this.requestedObstacle != this.BUFFALO)
      {
         this.isWrong = true;
      }
      else
      {
         this.isWrong = false;
         this.requestedObstacle = 0;
      }
   }
   function doTumbleweed()
   {
      var _loc3_ = this.depthMgr.getObjDepth();
      var _loc2_ = this.scene.attachMovie("Tumbleweed","tum" + _loc3_,_loc3_);
      _loc2_._x = this.rightLimit + _loc2_._width + 100 * Math.random();
      _loc2_._y = this.stagePlat._y - 60 - 40 * Math.random();
      _loc2_._xscale = _loc2_._yscale = 80 + 20 * Math.random();
      _loc2_.vx = -8 - 8 * Math.random();
      _loc2_.vy = -4 - 4 * Math.random();
      _loc2_.doStart(this.stagePlat);
   }
   function makeBuffalo()
   {
      var _loc3_ = this.depthMgr.getObjDepth();
      var _loc2_ = this.scene.attachMovie("Buffalo","buffalo" + _loc3_,_loc3_);
      _loc2_._x = this.rightLimit + _loc2_._width;
      _loc2_._y = this.stagePlat._y - 60;
      return _loc2_;
   }
   function cueNextObstacle()
   {
      this.nextObstacle = this.nextObstacle % 3 + 1;
      this.requestedObstacle = this.nextObstacle;
      this.lastObstacleTime = 0;
      this.cueObstacle(this.nextObstacle);
   }
   function cueObstacle(obst)
   {
      this.requestedObstacle = obst;
      if(this.requestedObstacle == this.TORNADO)
      {
         delete this.char.sayFunction;
         _root.manualSay(this.char,"Cue the tornado!");
      }
      else if(this.requestedObstacle == this.BUFFALO)
      {
         delete this.char.sayFunction;
         _root.manualSay(this.char,"We need more\nbuffalo!");
      }
      else
      {
         delete this.char.sayFunction;
         _root.manualSay(this.char,"Cue the villain!");
      }
   }
   function sayWaiting()
   {
      this.char.sayFunction = mx.utils.Delegate.create(this,this.sayWrongDone);
      this.lastObstacleTime = 0;
      if(this.requestedObstacle == this.DONKEY)
      {
         _root.manualSay(this.char,"Where\'s the villain?");
      }
      else if(this.requestedObstacle == this.TORNADO)
      {
         _root.manualSay(this.char,"I\'m still waiting\nfor that tornado.");
      }
      else
      {
         if(this.requestedObstacle != this.BUFFALO)
         {
            return undefined;
         }
         _root.manualSay(this.char,"I don\'t see\na buffalo.");
      }
   }
   function sayWrong()
   {
      this.char.sayFunction = mx.utils.Delegate.create(this,this.sayWrongDone);
      this.lastObstacleTime = 0;
      var _loc3_ = Math.random();
      if(_loc3_ < 0.33)
      {
         _root.manualSay(this.char,"What? This is all\nwrong!");
      }
      else if(_loc3_ < 0.66)
      {
         _root.manualSay(this.char,"That wasn\'t the cue!");
      }
      else
      {
         _root.manualSay(this.char,"This isn\'t in\nthe script!");
      }
   }
   function sayWrongDone()
   {
      this.lastObstacleTime = 0;
      this.wrongCount++;
      if(this.wrongCount == 3)
      {
         this.doScriptLose();
      }
   }
   function obstacleDone()
   {
      if(this.curObstacle instanceof Buffalo)
      {
         this.curObstacle.removeMovieClip();
      }
      else if(this.curObstacle instanceof Tornado)
      {
         this.scene.fan.moveOut();
      }
      this.obstaclesTotal++;
      this.curObstacle = null;
      this.enableBtns();
   }
   function doJump()
   {
      this.actor.jump();
   }
   function initPlat(p)
   {
      p.radius = p._width / 2;
      p._visible = false;
   }
   function initChars()
   {
      this.char = this.scene.char;
      this.char._visible = false;
      this.npc1 = this.scene.char1;
      this.npc2 = this.scene.char2;
      _root.nextFrame();
   }
   function enableBtns()
   {
      this.btnDonkey.doEnable();
      this.btnTornado.doEnable();
      this.btnBuffalo.doEnable();
   }
   function disableBtns()
   {
      this.btnDonkey.doDisable();
      this.btnTornado.doDisable();
      this.btnBuffalo.doDisable();
   }
   function initBtns()
   {
      var _loc2_ = this.depthMgr.BTN_DEPTH;
      this.btnDonkey = this.scene.btnDonkey;
      this.btnDonkey.swapDepths(_loc2_++);
      this.btnDonkey.clickFunc = mx.utils.Delegate.create(this,this.doDonkey);
      this.btnTornado = this.scene.btnTornado;
      this.btnTornado.swapDepths(_loc2_++);
      this.btnTornado.clickFunc = mx.utils.Delegate.create(this,this.doTornado);
      this.btnBuffalo = this.scene.btnBuffalo;
      this.btnBuffalo.swapDepths(_loc2_);
      this.btnBuffalo.clickFunc = mx.utils.Delegate.create(this,this.doBuffalo);
   }
   function usePointerArrow()
   {
      _root.pointer.gotoAndStop("arrow");
   }
   function killEnterFrames()
   {
      delete _root.camera.onEnterFrame;
      delete _root.pan;
      _root.camera._x = _root.camera._y = 0;
      delete this.npc1.onEnterFrame;
      delete this.npc2.onEnterFrame;
      delete this.char.onEnterFrame;
      delete this.npc1.onRollOver;
      delete this.npc1.onPress;
      delete this.npc2.onRollOver;
      delete this.npc2.onPress;
   }
}
