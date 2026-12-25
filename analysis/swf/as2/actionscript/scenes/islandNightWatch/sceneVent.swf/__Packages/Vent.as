class Vent extends NightWatchScene
{
   var _npc;
   var _player;
   var acA;
   var acALanding;
   var acB;
   var arm;
   var base;
   var baseGround;
   var baseballCard;
   var blockInput;
   var cameraTarget;
   var char;
   var cubbyLanding;
   var dropLanding;
   var floatingALanding;
   var floatingBLanding;
   var fountainBG;
   var g1;
   var g2;
   var g3;
   var g4;
   var g5;
   var g6;
   var g7;
   var g8;
   var g9;
   var g10;
   var g11;
   var g12;
   var gasLanding;
   var gearsHit1;
   var gearsHit2;
   var gearsLanding;
   var grateBlock;
   var hand;
   var item;
   var mainLanding;
   var mainVent;
   var npcTarget;
   var panTarget;
   var sceneContainer;
   var sg1;
   var sg2;
   var sg3;
   var sg4;
   var sg5;
   var targetBlockX;
   var targetBlockY;
   var torchCont;
   var torchSwinger;
   var turbineWindA;
   var turbineWindB;
   var currStage = 1;
   var systemBOn = true;
   var systemAOn = false;
   var torching = false;
   var blockSize = 50;
   var counter = 0;
   function Vent(container, base)
   {
      super(container,base);
   }
   function destroy()
   {
      super.destroy();
   }
   function create()
   {
      super.create();
      var _loc3_ = super.sceneContainer.panBoundingBox;
      super.baseGround = 1884;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Vent";
      super.roomNo = 781;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._npc = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,16441545,4536617,"casual",6,1,"nw_burg",1,"nw_burg","nw_burg",1,"nw_moneysack",1,1),[0,0,0,0]);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      this._player.clip._x = 43;
      this._player.clip._y = 1884;
      this.g1 = super.sceneContainer.g1;
      this.g2 = super.sceneContainer.g2;
      this.g3 = super.sceneContainer.g3;
      this.g4 = super.sceneContainer.g4;
      this.g5 = super.sceneContainer.g5;
      this.g6 = super.sceneContainer.g6;
      this.g7 = super.sceneContainer.g7;
      this.g8 = super.sceneContainer.g8;
      this.g9 = super.sceneContainer.g9;
      this.g10 = super.sceneContainer.g10;
      this.g11 = super.sceneContainer.g11;
      this.g12 = super.sceneContainer.g12;
      this.sg1 = super.sceneContainer.sg1;
      this.sg2 = super.sceneContainer.sg2;
      this.sg3 = super.sceneContainer.sg3;
      this.sg4 = super.sceneContainer.sg4;
      this.sg5 = super.sceneContainer.sg5;
      this.turbineWindA = this.sceneContainer.turbineWindA;
      this.turbineWindB = this.sceneContainer.turbineWindB;
      this.panTarget = this.sceneContainer.panTarget;
      this.npcTarget = this.sceneContainer.npcTarget;
      this.mainLanding = this.sceneContainer.mainLanding;
      this.cubbyLanding = this.sceneContainer.cubbyLanding;
      this.gearsLanding = this.sceneContainer.gearsLanding;
      this.dropLanding = this.sceneContainer.dropLanding;
      this.floatingBLanding = this.sceneContainer.floatingBLanding;
      this.floatingALanding = this.sceneContainer.floatingALanding;
      this.acALanding = this.sceneContainer.acALanding;
      this.gasLanding = this.sceneContainer.gasLanding;
      this.gearsHit1 = this.sceneContainer.gearsHit1;
      this.gearsHit2 = this.sceneContainer.gearsHit2;
      this.acB = this.sceneContainer.acB;
      this.acA = this.sceneContainer.acA;
      this.baseballCard = this.sceneContainer.baseballCard;
      this.baseballCard._visible = false;
      this.fountainBG = this.sceneContainer.fountainBG;
      this.mainVent = this.sceneContainer.mainVent;
      this.grateBlock = this.sceneContainer.grateBlock;
      this.sceneContainer.safetyPlat.id = "nohit";
      this._npc.clip.savedOnPress = this._npc.clip.onPress;
      delete this._npc.clip.onRollOver;
      delete this._npc.clip.onPress;
      this._npc.clip._xscale = -100;
      this.setupGrates();
      this.setHitBlock();
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.update);
   }
   function setHitBlock()
   {
      this.hand = this._player.clip.avatar.hand1;
      this.arm = this._player.clip.avatar.arm1;
      this.item = this._player.clip.avatar.item;
      this.item.savedEnterFrame = this.item.onEnterFrame;
      delete this.item.onEnterFrame;
      this.targetBlockX = this.char._x;
      this.targetBlockY = this.char._y;
      this.sceneContainer.createEmptyMovieClip("torchSwinger",this.sceneContainer.getNextHighestDepth());
      this.torchSwinger = this.sceneContainer.torchSwinger;
      this.torchCont = this.item.createEmptyMovieClip("torchCont",this.item.getNextHighestDepth());
      this.torchCont._x = -21;
      this.torchCont._y = 61;
      this.torchCont._rotation = 11;
      this.torchSwinger.mag = 0;
      this.torchSwinger.t = 0;
      this.torchSwinger.onEnterFrame = Delegate.create(this,this.swingTorch);
   }
   function hitBlock(clip)
   {
      this.targetBlockX = clip._x + this.blockSize / 2;
      this.targetBlockY = clip._y + this.blockSize / 2;
      this.torchSwinger.t = 1.5707963267948966;
      this.torchSwinger.mag = 20;
      if(this._player.clip._x > clip._x)
      {
         if(this._player.clip._xscale < 0)
         {
            this._player.clip._xscale *= -1;
         }
      }
      else if(this._player.clip._xscale > 0)
      {
         this._player.clip._xscale *= -1;
      }
   }
   function swingTorch()
   {
      if(this.torchSwinger.mag > 0)
      {
         this.torchSwinger.dx = this._player.clip.dir * (this.targetBlockX - this._player.clip._x);
         this.torchSwinger.dy = this.targetBlockY - (this._player.clip._y - this._player.clip.charScale / 2);
         this.torchSwinger.radians = Math.atan2(this.torchSwinger.dy,this.torchSwinger.dx);
         this.torchSwinger.gx = this.arm._x + 80 * Math.cos(this.torchSwinger.radians);
         this.torchSwinger.gy = this.arm._y + 80 * Math.sin(this.torchSwinger.radians) - Math.abs(this.torchSwinger.mag * Math.sin(this.torchSwinger.t));
         this.item._rotation = 180 * this.torchSwinger.radians / 3.141592653589793 + 180 + Math.abs(0.1 * this.torchSwinger.mag * Math.sin(this.torchSwinger.t)) + 80;
         this.torchSwinger.t += 0.15;
         if(this.torchSwinger.t >= 12.566370614359172)
         {
            this.torchSwinger.mag = 0;
            this.torching = false;
         }
      }
      else
      {
         this.torchSwinger.gx = 30;
         this.torchSwinger.gy = 30;
         this.item._rotation = 0;
      }
      this.hand._x += (this.torchSwinger.gx - this.hand._x) / 2;
      this.hand._y += (this.torchSwinger.gy - this.hand._y) / 2;
      this.item._x = this.hand._x;
      this.item._y = this.hand._y;
   }
   function setupGrates()
   {
      this.g1.init(this.sceneContainer.w1,null);
      this.g2.init(this.sceneContainer.w2,null);
      this.g3.init(this.sceneContainer.w3,null);
      this.g4.init(this.sceneContainer.w4,null);
      this.g5.init(this.sceneContainer.w5,null);
      this.g6.init(this.sceneContainer.c1,this.sceneContainer.p1);
      this.g7.init(this.sceneContainer.c2,this.sceneContainer.p2);
      this.g8.init(this.sceneContainer.c3,this.sceneContainer.p3);
      this.g9.init(this.sceneContainer.c4,this.sceneContainer.p4);
      this.g10.init(this.sceneContainer.c5,this.sceneContainer.p5);
      this.g11.init(this.sceneContainer.c6,this.sceneContainer.p6);
      this.g12.init(this.sceneContainer.c7,this.sceneContainer.p7);
      this.sg1.init(this.sceneContainer.sgw1);
      this.sg2.init(this.sceneContainer.sgw2);
      this.sg3.init(this.sceneContainer.sgw3);
      this.sg4.init(this.sceneContainer.sgw4);
      this.sg5.init(this.sceneContainer.sgw5);
      this.sg2.grateTorched = true;
      this.sceneContainer.w5.id = "hit";
      this.g5.gotoAndStop("closed");
      this.grateBlock.onRollOver = _root.useArrow;
      this.grateBlock.onRelease = Delegate.create(this,this.grateBlockOnPress);
      this.stopSystemA();
      this.setupStage1();
   }
   function grateBlockOnPress()
   {
      _root.manualSay(this._player.clip,"I could get lost in here.\nMaybe I should follow\nthe thief!");
   }
   function update()
   {
      if(this.systemBOn)
      {
         this.turbineWindB.update();
      }
      if(this.systemAOn)
      {
         this.turbineWindA.update();
      }
      this.fountainBG._x = this.sceneContainer.bg._x;
      this.fountainBG._y = this.sceneContainer.bg._y;
   }
   function setupStage1()
   {
      this._player.clip._xscale = - this._player.clip.charScale;
      this.base.manualSay(this._player.clip,"It sure is windy in here!");
      this.g1.closeGrate();
      this.g1.onEnterFrame = Delegate.create(this,this.checkStage1);
   }
   function checkStage1()
   {
      if(this._player.clip._x > 830)
      {
         this.blockInput = true;
         this.cameraTarget = this.panTarget;
         this._player.moveToPoint(new flash.geom.Point(912,1884));
         super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.stage1));
         delete this.g1.onEnterFrame;
      }
   }
   function stage1()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      this._npc.clip._xscale = 100;
      this._npc.clip.action("laugh");
      super.timer.setTimer(1.8,Delegate.create(this,this.sayStage1));
   }
   function sayStage1()
   {
      _root.manualSay(this._npc.clip,"You\'ll never catch me!");
      this._npc.clip.sayFunction = Delegate.create(this,this.stage1_2);
   }
   function stage1_2()
   {
      _root.manualSay(this._npc.clip,"I know every inch of\nthis mall and its\nsecurity systems!");
      this._npc.clip.sayFunction = Delegate.create(this,this.runOffStage1);
   }
   function runOffStage1()
   {
      delete this._npc.clip.sayFunction;
      this._npc.clip.canRun = true;
      this.cameraTarget = this._npc;
      this._npc.clip.clickClipTarget(this.npcTarget);
      this._npc.clip.reachedTargetFunction = Delegate.create(this,this.moveToStage4);
      super.timer.setTimer(1,Delegate.create(this,this.closeSG2));
   }
   function closeSG2()
   {
      this.g2.closeGrate();
   }
   function moveToStage4()
   {
      this._npc.clip.checkHits = true;
      this.cameraTarget = this._player.clip;
      this.blockInput = false;
      this.g3.closeGrate();
      this.g4.closeGrate();
      this._npc.clip._x = 3000;
      this._npc.clip._y = 522;
      this._npc.clip.targetX = 3000;
      this._npc.clip.targetY = 522;
      this._npc.clip._xscale = -100;
      this.currStage = 4;
      this.gearsLanding.onEnterFrame = Delegate.create(this,this.checkStage4);
   }
   function checkStage4()
   {
      if(this._player.clip.currentHit == this.gearsLanding)
      {
         this.blockInput = true;
         this._player.moveToPoint(new flash.geom.Point(this._npc.clip._x + 200,this._npc.clip._y));
         _root.manualSay(this._npc.clip,"You’re persistent, I’ll give\nyou that! But I’ve got a\nbaseball card to sell.");
         this._npc.clip.sayFunction = Delegate.create(this,this.stage4_1);
         delete this.gearsLanding.onEnterFrame;
      }
   }
   function stage4_1()
   {
      this.npcTarget._x = 2771;
      this.npcTarget._y = 223;
      this.gearsHit1.id = "nohit";
      this.gearsHit2.id = "nohit";
      this._npc.clip.clickClipTarget(this.npcTarget);
      this._npc.clip.reachedTargetFunction = Delegate.create(this,this.moveToStage5);
      this.gearsLanding.onEnterFrame = Delegate.create(this,this.moveNPCTarget);
      super.timer.setTimer(1,Delegate.create(this,this.dropTopGrates));
   }
   function dropTopGrates()
   {
      this.g6.closeGrate();
      this.g7.closeGrate();
      this.g8.closeGrate();
      this.g9.closeGrate();
      this.g10.closeGrate();
      this.g11.closeGrate();
      this.g12.closeGrate();
   }
   function moveNPCTarget()
   {
      if(this.npcTarget._x > 2300)
      {
         this.npcTarget._x -= 10;
      }
      else
      {
         this.npcTarget._x = 2300;
         this.npcTarget._y = 521;
         delete this.gearsLanding.onEnterFrame;
      }
   }
   function moveToStage5()
   {
      this.blockInput = false;
      this.gearsHit1.id = "hit";
      this.gearsHit2.id = "hit";
      if(this.systemBOn)
      {
         this._npc.clip.platformOff();
         this.dropLanding.id = "nohit";
         this._npc.clip._x = 2300;
         this._npc.clip._y = 863;
         this._npc.clip.targetX = 2300;
         this._npc.clip.targetY = 863;
         this._npc.clip._xscale = 100;
         this.floatingBLanding.onEnterFrame = Delegate.create(this,this.checkStage5);
      }
      else
      {
         this._npc.clip.platformOff();
         this.dropLanding.id = "nohit";
         this.sceneContainer.floatingA._rotation = 0;
         this.sceneContainer.floatingALanding._rotation = 0;
         this.sceneContainer.floatingA._x = 1540;
         this.sceneContainer.floatingALanding._x = 1678;
         this.sceneContainer.floatingA._y = 1040;
         this.sceneContainer.floatingALanding._y = 1040;
         this.moveToStage6();
      }
      super.timer.setTimer(1,Delegate.create(this,this.restoreDropLanding));
   }
   function restoreDropLanding()
   {
      this.dropLanding.id = "hit";
      this.currStage = 5;
   }
   function checkStage5()
   {
      if(this._player.clip.currentHit == this.floatingBLanding)
      {
         this.blockInput = true;
         _root.trc("on floating b");
         delete this._npc.clip.sayFunction;
         this._npc.clip.interaction = "phrase";
         this._npc.clip.talkyText = "You\'re really starting\nto get on my nerves!";
         this._npc.clip.savedOnPress();
         this._npc.clip.sayFunction = Delegate.create(this,this.stage5_1);
         delete this.floatingBLanding.onEnterFrame;
      }
   }
   function stage5_1()
   {
      this.npcTarget._x = 2134;
      this.npcTarget._y = 863;
      this._npc.clip.clickClipTarget(this.npcTarget);
      this._npc.clip.reachedTargetFunction = Delegate.create(this,this.resetStage5);
      this.floatingBLanding.onEnterFrame = Delegate.create(this,this.pushOffFloatingB);
   }
   function resetStage5()
   {
      this.npcTarget._x = 2300;
      this.npcTarget._y = 863;
      this.blockInput = false;
      this._npc.clip.clickClipTarget(this.npcTarget);
      this._npc.clip.reachedTargetFunction = Delegate.create(this,this.resetStage5_1);
   }
   function resetStage5_1()
   {
      this._npc.clip._xscale = 100;
      this.floatingBLanding.onEnterFrame = Delegate.create(this,this.checkStage5);
   }
   function pushOffFloatingB()
   {
      if(!this._player.clip.hurting)
      {
         if(this._npc.clip.hit.hitTest(this._player.clip))
         {
            this._player.knockBack(-20,-20,5,"ouch");
            delete this.floatingBLanding.onEnterFrame;
         }
      }
   }
   function turnOffSystemB()
   {
      this.systemBOn = false;
      this.systemAOn = true;
      this.sceneContainer.turbineB.gotoAndStop(1);
      this.sceneContainer.fanB1.gotoAndStop(1);
      this.sceneContainer.fanB2.gotoAndStop(1);
      this.sceneContainer.fanB3.gotoAndStop(1);
      this.sceneContainer.vertFanB.id = "nohit";
      this.sceneContainer.turbineA.play();
      this.sceneContainer.fanA1.play();
      this.sceneContainer.fanA2.play();
      this.sceneContainer.vertFanA.id = "hit";
      if(this.currStage == 4)
      {
         this.floatingBLanding.onEnterFrame = Delegate.create(this,this.dropFloatingB);
      }
      else if(this.currStage == 5)
      {
         this.sceneContainer.floatingA._rotation = 0;
         this.sceneContainer.floatingALanding._rotation = 0;
         this.sceneContainer.floatingA._x = 1540;
         this.sceneContainer.floatingALanding._x = 1678;
         this.sceneContainer.floatingA._y = 1040;
         this.sceneContainer.floatingALanding._y = 1040;
         this._npc.clip.clickClipTarget(this.mainLanding);
         this._npc.clip.reachedTargetFunction = Delegate.create(this,this.moveToStage6);
         delete this.floatingBLanding.onEnterFrame;
         this.floatingBLanding.onEnterFrame = Delegate.create(this,this.dropFloatingB);
      }
   }
   function dropFloatingB()
   {
      if(this.floatingBLanding._y < 1100)
      {
         this.floatingBLanding._y += 5;
         this.sceneContainer.floatingB._y += 5;
      }
      else
      {
         this.floatingBLanding._rotation = -50;
         this.sceneContainer.floatingB._rotation = -50;
         this.floatingBLanding._x = 2176;
         this.sceneContainer.floatingB._x = 2085;
         this.floatingBLanding._y = 1214;
         this.sceneContainer.floatingB._y = 1321;
         delete this.floatingBLanding.onEnterFrame;
      }
   }
   function moveToStage6()
   {
      this._npc.clip._x = 1680;
      this._npc.clip._y = 1038;
      this._npc.clip.targetX = 1680;
      this._npc.clip.targetY = 1038;
      this._npc.clip._xscale = -100;
      this.cameraTarget = this._npc;
      this.blockInput = true;
      _root.manualSay(this._npc.clip,"Ha, this isn\'t over yet!");
      this._npc.clip.sayFunction = Delegate.create(this,this.setupForStage6);
      this.floatingALanding.onEnterFrame = Delegate.create(this,this.raiseFloatingA);
      this.currStage = 6;
      this.g5.grateTorched = false;
      this.g5.gotoAndStop(1);
      this.sg2.grateTorched = false;
      this.sceneContainer.w5.id = "nohit";
      this.grateBlock._visible = false;
      delete this.grateBlock.onRollOver;
      delete this.grateBlock.onRelease;
   }
   function raiseFloatingA()
   {
      if(this.floatingALanding._y > 863)
      {
         this.floatingALanding._y -= 2;
         this.sceneContainer.floatingA._y -= 2;
      }
      else
      {
         this.floatingALanding._y = 863;
         this.sceneContainer.floatingA._y = 863;
         delete this.floatingALanding.onEnterFrame;
      }
   }
   function setupForStage6()
   {
      this.sceneContainer.safetyPlat.id = "hit";
      this.cameraTarget = this._player;
      this.blockInput = false;
      this.stage6_2();
   }
   function stage6_2()
   {
      this.npcTarget._x = 923;
      this.npcTarget._y = 869;
      this._npc.clip.clickClipTarget(this.npcTarget);
      this._npc.clip.reachedTargetFunction = Delegate.create(this,this.stage6_3);
   }
   function stage6_3()
   {
      this.sceneContainer.safetyPlat.id = "nohit";
      this.cameraTarget = this._player;
      this.blockInput = false;
      this._npc.clip.platformOff();
      this.sceneContainer.sectionBFirstLanding.id = "nohit";
      this._npc.clip._x = 853;
      this._npc.clip._y = 1553;
      this._npc.clip.targetX = 853;
      this._npc.clip.targetY = 1553;
      this._npc.clip._xscale = 100;
      this.g5.closeGrate();
      super.timer.setTimer(1,Delegate.create(this,this.resetSectionBFirstLanding));
   }
   function resetSectionBFirstLanding()
   {
      this.sceneContainer.sectionBFirstLanding.id = "hit";
      this.currStage = 7;
      this.acALanding.onEnterFrame = Delegate.create(this,this.checkStage7);
   }
   function checkStage7()
   {
      if(this._player.clip.currentHit == this.acALanding)
      {
         this.blockInput = true;
         this.cameraTarget = this._npc;
         delete this._npc.clip.sayFunction;
         _root.manualSay(this._npc.clip,"Yikes!");
         this.acALanding.onEnterFrame = Delegate.create(this,this.liftThief);
         this._npc.clip.avatar.gotoAndPlay("fall");
      }
   }
   function liftThief()
   {
      this._npc.clip.ground = this.baseGround;
      this._npc.clip.jumping = true;
      if(this._npc.clip.charState != "jump")
      {
         this._npc.clip.charState = "jump";
         if(Math.abs(this.char.spin) > 0)
         {
            this.char.avatar.gotoAndStop("spinning");
         }
         else
         {
            this._npc.clip.avatar.gotoAndPlay("falling");
         }
      }
      if(this._npc.clip._y > 928)
      {
         this._npc.clip.vSpeed = -8;
         if(this._npc.clip._x > 744)
         {
            this._npc.clip.targetX -= 7;
         }
         else
         {
            this._npc.clip.targetX = 744;
         }
      }
      else
      {
         this.blockInput = false;
         this.cameraTarget = this._player;
         delete this.acALanding.onEnterFrame;
         super.timer.setTimer(4,Delegate.create(this,this.moveToCanLine));
      }
   }
   function moveToCanLine()
   {
      this._npc.clip._x = 900;
      this._npc.clip._y = 526;
      this._npc.clip.targetX = 900;
      this._npc.clip.targetY = 526;
      this._npc.clip._xscale = 100;
      this._npc.clip.action("push");
      this.cameraTarget = this._npc.clip;
      this.blockInput = true;
      super.timer.setTimer(1,Delegate.create(this,this.sayCanLine));
   }
   function sayCanLine()
   {
      _root.manualSay(this._npc.clip,"That should keep you out!");
      this._npc.clip.sayFunction = Delegate.create(this,this.moveToStage8);
   }
   function moveToStage8()
   {
      delete this._npc.clip.sayFunction;
      this.npcTarget._x = 1420;
      this.npcTarget._y = 526;
      this.blockInput = false;
      this.cameraTarget = this._player;
      this._npc.clip.clickClipTarget(this.npcTarget);
      this._npc.clip.reachedTargetFunction = Delegate.create(this,this.setNpcLeft);
      this.currStage = 8;
      this.gasLanding.onEnterFrame = Delegate.create(this,this.checkStage8);
   }
   function turnOffSystemA()
   {
      this.stopSystemA();
      this.systemAOn = false;
      this.floatingALanding.onEnterFrame = Delegate.create(this,this.dropFloatingA);
   }
   function dropFloatingA()
   {
      if(this.sceneContainer.floatingA._y < 1106)
      {
         this.floatingALanding._y += 5;
         this.sceneContainer.floatingA._y += 5;
      }
      else if(this.sceneContainer.floatingA._rotation > -12)
      {
         this.sceneContainer.floatingA._rotation -= 2;
      }
      else
      {
         this.floatingALanding._rotation = -12;
         this.sceneContainer.floatingA._rotation = -12;
         this.floatingALanding._x = 1660;
         this.sceneContainer.floatingA._x = 1525;
         this.floatingALanding._y = 1077;
         this.sceneContainer.floatingA._y = 1106;
         delete this.floatingALanding.onEnterFrame;
      }
   }
   function checkStage8()
   {
      if(this._player.clip.currentHit == this.gasLanding)
      {
         this.blockInput = true;
         this._npc.clip._xscale = 100;
         delete this.gasLanding.onEnterFrame;
         this.stage8_2();
      }
   }
   function stage8_2()
   {
      this.cameraTarget = this._player;
      _root.manualSay(this._player.clip,"Gotcha, you\'re trapped now!");
      this._player.clip.sayFunction = Delegate.create(this,this.stage8_3);
   }
   function stage8_3()
   {
      this.cameraTarget = this._npc;
      _root.camera.scene.char.avatar.itemFrame = 1;
      _root.camera.scene.char.avatar.setParts();
      _root.camera.scene.char.avatar.savePartsToSO();
      _root.manualSay(this._npc.clip,"Not quite!");
      this._npc.clip.sayFunction = Delegate.create(this,this.stage8_4);
   }
   function stage8_4()
   {
      this._npc.clip.clickClipTarget(this.mainLanding);
      this._npc.clip.reachedTargetFunction = Delegate.create(this,this.completeStage8);
      super.timer.setTimer(1.8,Delegate.create(this,this.resetCameraTarget));
   }
   function resetCameraTarget()
   {
      this.cameraTarget = this._player;
   }
   function completeStage8()
   {
      this.currStage = 9;
      this._npc.clip._x = 2043;
      this._npc.clip.targetX = 2043;
      this._npc.clip.action("dizzy");
      this.baseballCard._visible = true;
      delete this._npc.clip.reachedTargetFunction;
      this._player.moveToPoint(new flash.geom.Point(this.mainLanding._x - 100,this.mainLanding._y - 150));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.stage9));
   }
   function stage9()
   {
      this.cameraTarget = this.baseballCard;
      super.eventManager.remove(this._player,"player","ReachedPoint");
      this.blockInput = true;
      this._player.clip.avatar.action("dizzystart");
      super.timer.setTimer(2,Delegate.create(this,this.stage9_1));
   }
   function stage9_1()
   {
      this._npc.clip._xscale = 100;
      this.stage9_3();
   }
   function stage9_3()
   {
      _root.manualSay(this._player.clip,"Looks like you\ndropped something.");
      this._player.clip.sayFunction = Delegate.create(this,this.stage9_4);
   }
   function stage9_4()
   {
      delete this._player.clip.sayFunction;
      this._player.clip.clickClipTarget(this.baseballCard);
      this.baseballCard.targetFunction = Delegate.create(this,this.awardBaseballCard);
   }
   function awardBaseballCard()
   {
      this.baseballCard._visible = false;
      _root.pickedItem = this.baseballCardNum;
      _root.popup("getcard.swf");
      super.timer.setTimer(3,Delegate.create(this,this.stage9_5));
   }
   function stage9_5()
   {
      _root.manualSay(this._npc.clip,"Hey, give that back!\nI stole it fair and square!");
      this._npc.clip.sayFunction = Delegate.create(this,this.stage9_6);
   }
   function stage9_6()
   {
      delete this._npc.clip.sayFunction;
      this._npc.clip.clickClipTarget(this._player.clip);
      this.mainLanding.onEnterFrame = Delegate.create(this,this.checkFight);
   }
   function checkFight()
   {
      if(this._npc.clip._x < this._player.clip._x + 10)
      {
         this.stage9_7();
         delete this.mainLanding.onEnterFrame;
      }
   }
   function stage9_7()
   {
      this.mainVent.speed = 5;
      this.mainVent.onEnterFrame = Delegate.create(this,this.dropMainVent);
      this.sceneContainer.bg.swapDepths(this.sceneContainer.fg);
      this._npc.clip.platformOff();
      this._player.clip.platformOff();
      this._npc.knockBack(-1,-20,5,"");
      this._player.knockBack(-1,-20,5,"");
      this.mainLanding.id = "nohit";
      this._player.clip.avatar.completeEvent("nightwatch_fellThroughVent");
   }
   function dropMainVent()
   {
      if(this.mainVent._y < 2000)
      {
         this.mainVent.speed += 0.5;
         this.mainVent._y += this.mainVent.speed;
         this.mainVent._rotation += 2;
      }
      else
      {
         _root.trc("VENT COMPLETED");
         this._player.clip.loadScene("MallMiddle",1590,550,"NightWatch");
         delete this.mainVent.onEnterFrame;
      }
   }
   function stopSystemA()
   {
      this.sceneContainer.turbineA.gotoAndStop(1);
      this.sceneContainer.fanA1.gotoAndStop(1);
      this.sceneContainer.fanA2.gotoAndStop(1);
      this.sceneContainer.vertFanA.id = "nohit";
   }
   function setNpcRight()
   {
      this._npc.clip._xscale = -100;
   }
   function setNpcLeft()
   {
      this._npc.clip._xscale = 100;
   }
   function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
   }
}
