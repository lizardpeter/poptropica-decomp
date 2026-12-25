class Vent extends NightWatchScene
{
   var currStage = 1;
   var systemBOn = true;
   var systemAOn = false;
   var torching = false;
   var blockSize = 50;
   var counter = 0;
   function Vent(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function destroy()
   {
      super.destroy();
   }
   function create()
   {
      super.create();
      var _loc3_ = super.__get__sceneContainer().panBoundingBox;
      super.__set__baseGround(1884);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Vent");
      super.__set__roomNo(781);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._npc = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 16441545, 4536617, "casual", 6, 1, "nw_burg", 1, "nw_burg", "nw_burg", 1, "nw_moneysack", 1, 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      this._player.__get__clip()._x = 43;
      this._player.__get__clip()._y = 1884;
      this.g1 = super.__get__sceneContainer().g1;
      this.g2 = super.__get__sceneContainer().g2;
      this.g3 = super.__get__sceneContainer().g3;
      this.g4 = super.__get__sceneContainer().g4;
      this.g5 = super.__get__sceneContainer().g5;
      this.g6 = super.__get__sceneContainer().g6;
      this.g7 = super.__get__sceneContainer().g7;
      this.g8 = super.__get__sceneContainer().g8;
      this.g9 = super.__get__sceneContainer().g9;
      this.g10 = super.__get__sceneContainer().g10;
      this.g11 = super.__get__sceneContainer().g11;
      this.g12 = super.__get__sceneContainer().g12;
      this.sg1 = super.__get__sceneContainer().sg1;
      this.sg2 = super.__get__sceneContainer().sg2;
      this.sg3 = super.__get__sceneContainer().sg3;
      this.sg4 = super.__get__sceneContainer().sg4;
      this.sg5 = super.__get__sceneContainer().sg5;
      this.turbineWindA = this.__get__sceneContainer().turbineWindA;
      this.turbineWindB = this.__get__sceneContainer().turbineWindB;
      this.panTarget = this.__get__sceneContainer().panTarget;
      this.npcTarget = this.__get__sceneContainer().npcTarget;
      this.mainLanding = this.__get__sceneContainer().mainLanding;
      this.cubbyLanding = this.__get__sceneContainer().cubbyLanding;
      this.gearsLanding = this.__get__sceneContainer().gearsLanding;
      this.dropLanding = this.__get__sceneContainer().dropLanding;
      this.floatingBLanding = this.__get__sceneContainer().floatingBLanding;
      this.floatingALanding = this.__get__sceneContainer().floatingALanding;
      this.acALanding = this.__get__sceneContainer().acALanding;
      this.gasLanding = this.__get__sceneContainer().gasLanding;
      this.gearsHit1 = this.__get__sceneContainer().gearsHit1;
      this.gearsHit2 = this.__get__sceneContainer().gearsHit2;
      this.acB = this.__get__sceneContainer().acB;
      this.acA = this.__get__sceneContainer().acA;
      this.baseballCard = this.__get__sceneContainer().baseballCard;
      this.baseballCard._visible = false;
      this.fountainBG = this.__get__sceneContainer().fountainBG;
      this.mainVent = this.__get__sceneContainer().mainVent;
      this.grateBlock = this.__get__sceneContainer().grateBlock;
      this.__get__sceneContainer().safetyPlat.id = "nohit";
      this._npc.__get__clip().savedOnPress = this._npc.__get__clip().onPress;
      delete this._npc.__get__clip().onRollOver;
      delete this._npc.__get__clip().onPress;
      this._npc.__get__clip()._xscale = -100;
      this.setupGrates();
      this.setHitBlock();
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.update);
   }
   function setHitBlock()
   {
      this.hand = this._player.__get__clip().avatar.hand1;
      this.arm = this._player.__get__clip().avatar.arm1;
      this.item = this._player.__get__clip().avatar.item;
      this.item.savedEnterFrame = this.item.onEnterFrame;
      delete this.item.onEnterFrame;
      this.targetBlockX = this.__get__char()._x;
      this.targetBlockY = this.__get__char()._y;
      this.__get__sceneContainer().createEmptyMovieClip("torchSwinger", this.__get__sceneContainer().getNextHighestDepth());
      this.torchSwinger = this.__get__sceneContainer().torchSwinger;
      this.torchCont = this.item.createEmptyMovieClip("torchCont", this.item.getNextHighestDepth());
      this.torchCont._x = -21;
      this.torchCont._y = 61;
      this.torchCont._rotation = 11;
      this.torchSwinger.mag = 0;
      this.torchSwinger.t = 0;
      this.torchSwinger.onEnterFrame = Delegate.create(this, this.swingTorch);
   }
   function hitBlock(clip)
   {
      this.targetBlockX = clip._x + this.blockSize / 2;
      this.targetBlockY = clip._y + this.blockSize / 2;
      this.torchSwinger.t = 1.5707963267948966;
      this.torchSwinger.mag = 20;
      if(this._player.__get__clip()._x > clip._x)
      {
         if(this._player.__get__clip()._xscale < 0)
         {
            this._player.__get__clip()._xscale *= -1;
         }
      }
      else if(this._player.__get__clip()._xscale > 0)
      {
         this._player.__get__clip()._xscale *= -1;
      }
   }
   function swingTorch()
   {
      if(this.torchSwinger.mag > 0)
      {
         this.torchSwinger.dx = this._player.__get__clip().dir * (this.targetBlockX - this._player.__get__clip()._x);
         this.torchSwinger.dy = this.targetBlockY - (this._player.__get__clip()._y - this._player.__get__clip().charScale / 2);
         this.torchSwinger.radians = Math.atan2(this.torchSwinger.dy, this.torchSwinger.dx);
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
      this.g1.init(this.__get__sceneContainer().w1, null);
      this.g2.init(this.__get__sceneContainer().w2, null);
      this.g3.init(this.__get__sceneContainer().w3, null);
      this.g4.init(this.__get__sceneContainer().w4, null);
      this.g5.init(this.__get__sceneContainer().w5, null);
      this.g6.init(this.__get__sceneContainer().c1, this.__get__sceneContainer().p1);
      this.g7.init(this.__get__sceneContainer().c2, this.__get__sceneContainer().p2);
      this.g8.init(this.__get__sceneContainer().c3, this.__get__sceneContainer().p3);
      this.g9.init(this.__get__sceneContainer().c4, this.__get__sceneContainer().p4);
      this.g10.init(this.__get__sceneContainer().c5, this.__get__sceneContainer().p5);
      this.g11.init(this.__get__sceneContainer().c6, this.__get__sceneContainer().p6);
      this.g12.init(this.__get__sceneContainer().c7, this.__get__sceneContainer().p7);
      this.sg1.init(this.__get__sceneContainer().sgw1);
      this.sg2.init(this.__get__sceneContainer().sgw2);
      this.sg3.init(this.__get__sceneContainer().sgw3);
      this.sg4.init(this.__get__sceneContainer().sgw4);
      this.sg5.init(this.__get__sceneContainer().sgw5);
      this.sg2.grateTorched = true;
      this.__get__sceneContainer().w5.id = "hit";
      this.g5.gotoAndStop("closed");
      this.grateBlock.onRollOver = _root.useArrow;
      this.grateBlock.onRelease = Delegate.create(this, this.grateBlockOnPress);
      this.stopSystemA();
      this.setupStage1();
   }
   function grateBlockOnPress()
   {
      _root.manualSay(this._player.__get__clip(), "I could get lost in here.\nMaybe I should follow\nthe thief!");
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
      this.fountainBG._x = this.__get__sceneContainer().bg._x;
      this.fountainBG._y = this.__get__sceneContainer().bg._y;
   }
   function setupStage1()
   {
      this._player.__get__clip()._xscale = -this._player.__get__clip().charScale;
      this.__get__base().manualSay(this._player.__get__clip(), "It sure is windy in here!");
      this.g1.closeGrate();
      this.g1.onEnterFrame = Delegate.create(this, this.checkStage1);
   }
   function checkStage1()
   {
      if(this._player.__get__clip()._x > 830)
      {
         this.__set__blockInput(true);
         this.__set__cameraTarget(this.panTarget);
         this._player.moveToPoint(new flash.geom.Point(912, 1884));
         super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.stage1));
         delete this.g1.onEnterFrame;
      }
   }
   function stage1()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      this._npc.__get__clip()._xscale = 100;
      this._npc.__get__clip().action("laugh");
      super.__get__timer().setTimer(1.8, Delegate.create(this, this.sayStage1));
   }
   function sayStage1()
   {
      _root.manualSay(this._npc.__get__clip(), "You'll never catch me!");
      this._npc.__get__clip().sayFunction = Delegate.create(this, this.stage1_2);
   }
   function stage1_2()
   {
      _root.manualSay(this._npc.__get__clip(), "I know every inch of\nthis mall and its\nsecurity systems!");
      this._npc.__get__clip().sayFunction = Delegate.create(this, this.runOffStage1);
   }
   function runOffStage1()
   {
      delete this._npc.__get__clip().sayFunction;
      this._npc.__get__clip().canRun = true;
      this.__set__cameraTarget(this._npc);
      this._npc.__get__clip().clickClipTarget(this.npcTarget);
      this._npc.__get__clip().reachedTargetFunction = Delegate.create(this, this.moveToStage4);
      super.__get__timer().setTimer(1, Delegate.create(this, this.closeSG2));
   }
   function closeSG2()
   {
      this.g2.closeGrate();
   }
   function moveToStage4()
   {
      this._npc.__get__clip().checkHits = true;
      this.__set__cameraTarget(this._player.clip);
      this.__set__blockInput(false);
      this.g3.closeGrate();
      this.g4.closeGrate();
      this._npc.__get__clip()._x = 3000;
      this._npc.__get__clip()._y = 522;
      this._npc.__get__clip().targetX = 3000;
      this._npc.__get__clip().targetY = 522;
      this._npc.__get__clip()._xscale = -100;
      this.currStage = 4;
      this.gearsLanding.onEnterFrame = Delegate.create(this, this.checkStage4);
   }
   function checkStage4()
   {
      if(this._player.__get__clip().currentHit == this.gearsLanding)
      {
         this.__set__blockInput(true);
         this._player.moveToPoint(new flash.geom.Point(this._npc.__get__clip()._x + 200, this._npc.__get__clip()._y));
         _root.manualSay(this._npc.__get__clip(), "You’re persistent, I’ll give\nyou that! But I’ve got a\nbaseball card to sell.");
         this._npc.__get__clip().sayFunction = Delegate.create(this, this.stage4_1);
         delete this.gearsLanding.onEnterFrame;
      }
   }
   function stage4_1()
   {
      this.npcTarget._x = 2771;
      this.npcTarget._y = 223;
      this.gearsHit1.id = "nohit";
      this.gearsHit2.id = "nohit";
      this._npc.__get__clip().clickClipTarget(this.npcTarget);
      this._npc.__get__clip().reachedTargetFunction = Delegate.create(this, this.moveToStage5);
      this.gearsLanding.onEnterFrame = Delegate.create(this, this.moveNPCTarget);
      super.__get__timer().setTimer(1, Delegate.create(this, this.dropTopGrates));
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
      this.__set__blockInput(false);
      this.gearsHit1.id = "hit";
      this.gearsHit2.id = "hit";
      if(this.systemBOn)
      {
         this._npc.__get__clip().platformOff();
         this.dropLanding.id = "nohit";
         this._npc.__get__clip()._x = 2300;
         this._npc.__get__clip()._y = 863;
         this._npc.__get__clip().targetX = 2300;
         this._npc.__get__clip().targetY = 863;
         this._npc.__get__clip()._xscale = 100;
         this.floatingBLanding.onEnterFrame = Delegate.create(this, this.checkStage5);
      }
      else
      {
         this._npc.__get__clip().platformOff();
         this.dropLanding.id = "nohit";
         this.__get__sceneContainer().floatingA._rotation = 0;
         this.__get__sceneContainer().floatingALanding._rotation = 0;
         this.__get__sceneContainer().floatingA._x = 1540;
         this.__get__sceneContainer().floatingALanding._x = 1678;
         this.__get__sceneContainer().floatingA._y = 1040;
         this.__get__sceneContainer().floatingALanding._y = 1040;
         this.moveToStage6();
      }
      super.__get__timer().setTimer(1, Delegate.create(this, this.restoreDropLanding));
   }
   function restoreDropLanding()
   {
      this.dropLanding.id = "hit";
      this.currStage = 5;
   }
   function checkStage5()
   {
      if(this._player.__get__clip().currentHit == this.floatingBLanding)
      {
         this.__set__blockInput(true);
         _root.trc("on floating b");
         delete this._npc.__get__clip().sayFunction;
         this._npc.__get__clip().interaction = "phrase";
         this._npc.__get__clip().talkyText = "You're really starting\nto get on my nerves!";
         this._npc.__get__clip().savedOnPress();
         this._npc.__get__clip().sayFunction = Delegate.create(this, this.stage5_1);
         delete this.floatingBLanding.onEnterFrame;
      }
   }
   function stage5_1()
   {
      this.npcTarget._x = 2134;
      this.npcTarget._y = 863;
      this._npc.__get__clip().clickClipTarget(this.npcTarget);
      this._npc.__get__clip().reachedTargetFunction = Delegate.create(this, this.resetStage5);
      this.floatingBLanding.onEnterFrame = Delegate.create(this, this.pushOffFloatingB);
   }
   function resetStage5()
   {
      this.npcTarget._x = 2300;
      this.npcTarget._y = 863;
      this.__set__blockInput(false);
      this._npc.__get__clip().clickClipTarget(this.npcTarget);
      this._npc.__get__clip().reachedTargetFunction = Delegate.create(this, this.resetStage5_1);
   }
   function resetStage5_1()
   {
      this._npc.__get__clip()._xscale = 100;
      this.floatingBLanding.onEnterFrame = Delegate.create(this, this.checkStage5);
   }
   function pushOffFloatingB()
   {
      if(!this._player.__get__clip().hurting)
      {
         if(this._npc.__get__clip().hit.hitTest(this._player.__get__clip()))
         {
            this._player.knockBack(-20, -20, 5, "ouch");
            delete this.floatingBLanding.onEnterFrame;
         }
      }
   }
   function turnOffSystemB()
   {
      this.systemBOn = false;
      this.systemAOn = true;
      this.__get__sceneContainer().turbineB.gotoAndStop(1);
      this.__get__sceneContainer().fanB1.gotoAndStop(1);
      this.__get__sceneContainer().fanB2.gotoAndStop(1);
      this.__get__sceneContainer().fanB3.gotoAndStop(1);
      this.__get__sceneContainer().vertFanB.id = "nohit";
      this.__get__sceneContainer().turbineA.play();
      this.__get__sceneContainer().fanA1.play();
      this.__get__sceneContainer().fanA2.play();
      this.__get__sceneContainer().vertFanA.id = "hit";
      if(this.currStage == 4)
      {
         this.floatingBLanding.onEnterFrame = Delegate.create(this, this.dropFloatingB);
      }
      else if(this.currStage == 5)
      {
         this.__get__sceneContainer().floatingA._rotation = 0;
         this.__get__sceneContainer().floatingALanding._rotation = 0;
         this.__get__sceneContainer().floatingA._x = 1540;
         this.__get__sceneContainer().floatingALanding._x = 1678;
         this.__get__sceneContainer().floatingA._y = 1040;
         this.__get__sceneContainer().floatingALanding._y = 1040;
         this._npc.__get__clip().clickClipTarget(this.mainLanding);
         this._npc.__get__clip().reachedTargetFunction = Delegate.create(this, this.moveToStage6);
         delete this.floatingBLanding.onEnterFrame;
         this.floatingBLanding.onEnterFrame = Delegate.create(this, this.dropFloatingB);
      }
   }
   function dropFloatingB()
   {
      if(this.floatingBLanding._y < 1100)
      {
         this.floatingBLanding._y += 5;
         this.__get__sceneContainer().floatingB._y += 5;
      }
      else
      {
         this.floatingBLanding._rotation = -50;
         this.__get__sceneContainer().floatingB._rotation = -50;
         this.floatingBLanding._x = 2176;
         this.__get__sceneContainer().floatingB._x = 2085;
         this.floatingBLanding._y = 1214;
         this.__get__sceneContainer().floatingB._y = 1321;
         delete this.floatingBLanding.onEnterFrame;
      }
   }
   function moveToStage6()
   {
      this._npc.__get__clip()._x = 1680;
      this._npc.__get__clip()._y = 1038;
      this._npc.__get__clip().targetX = 1680;
      this._npc.__get__clip().targetY = 1038;
      this._npc.__get__clip()._xscale = -100;
      this.__set__cameraTarget(this._npc);
      this.__set__blockInput(true);
      _root.manualSay(this._npc.__get__clip(), "Ha, this isn't over yet!");
      this._npc.__get__clip().sayFunction = Delegate.create(this, this.setupForStage6);
      this.floatingALanding.onEnterFrame = Delegate.create(this, this.raiseFloatingA);
      this.currStage = 6;
      this.g5.grateTorched = false;
      this.g5.gotoAndStop(1);
      this.sg2.grateTorched = false;
      this.__get__sceneContainer().w5.id = "nohit";
      this.grateBlock._visible = false;
      delete this.grateBlock.onRollOver;
      delete this.grateBlock.onRelease;
   }
   function raiseFloatingA()
   {
      if(this.floatingALanding._y > 863)
      {
         this.floatingALanding._y -= 2;
         this.__get__sceneContainer().floatingA._y -= 2;
      }
      else
      {
         this.floatingALanding._y = 863;
         this.__get__sceneContainer().floatingA._y = 863;
         delete this.floatingALanding.onEnterFrame;
      }
   }
   function setupForStage6()
   {
      this.__get__sceneContainer().safetyPlat.id = "hit";
      this.__set__cameraTarget(this._player);
      this.__set__blockInput(false);
      this.stage6_2();
   }
   function stage6_2()
   {
      this.npcTarget._x = 923;
      this.npcTarget._y = 869;
      this._npc.__get__clip().clickClipTarget(this.npcTarget);
      this._npc.__get__clip().reachedTargetFunction = Delegate.create(this, this.stage6_3);
   }
   function stage6_3()
   {
      this.__get__sceneContainer().safetyPlat.id = "nohit";
      this.__set__cameraTarget(this._player);
      this.__set__blockInput(false);
      this._npc.__get__clip().platformOff();
      this.__get__sceneContainer().sectionBFirstLanding.id = "nohit";
      this._npc.__get__clip()._x = 853;
      this._npc.__get__clip()._y = 1553;
      this._npc.__get__clip().targetX = 853;
      this._npc.__get__clip().targetY = 1553;
      this._npc.__get__clip()._xscale = 100;
      this.g5.closeGrate();
      super.__get__timer().setTimer(1, Delegate.create(this, this.resetSectionBFirstLanding));
   }
   function resetSectionBFirstLanding()
   {
      this.__get__sceneContainer().sectionBFirstLanding.id = "hit";
      this.currStage = 7;
      this.acALanding.onEnterFrame = Delegate.create(this, this.checkStage7);
   }
   function checkStage7()
   {
      if(this._player.__get__clip().currentHit == this.acALanding)
      {
         this.__set__blockInput(true);
         this.__set__cameraTarget(this._npc);
         delete this._npc.__get__clip().sayFunction;
         _root.manualSay(this._npc.__get__clip(), "Yikes!");
         this.acALanding.onEnterFrame = Delegate.create(this, this.liftThief);
         this._npc.__get__clip().avatar.gotoAndPlay("fall");
      }
   }
   function liftThief()
   {
      this._npc.__get__clip().ground = this.baseGround;
      this._npc.__get__clip().jumping = true;
      if(this._npc.__get__clip().charState != "jump")
      {
         this._npc.__get__clip().charState = "jump";
         if(Math.abs(this.__get__char().spin) > 0)
         {
            this.__get__char().avatar.gotoAndStop("spinning");
         }
         else
         {
            this._npc.__get__clip().avatar.gotoAndPlay("falling");
         }
      }
      if(this._npc.__get__clip()._y > 928)
      {
         this._npc.__get__clip().vSpeed = -8;
         if(this._npc.__get__clip()._x > 744)
         {
            this._npc.__get__clip().targetX -= 7;
         }
         else
         {
            this._npc.__get__clip().targetX = 744;
         }
      }
      else
      {
         this.__set__blockInput(false);
         this.__set__cameraTarget(this._player);
         delete this.acALanding.onEnterFrame;
         super.__get__timer().setTimer(4, Delegate.create(this, this.moveToCanLine));
      }
   }
   function moveToCanLine()
   {
      this._npc.__get__clip()._x = 900;
      this._npc.__get__clip()._y = 526;
      this._npc.__get__clip().targetX = 900;
      this._npc.__get__clip().targetY = 526;
      this._npc.__get__clip()._xscale = 100;
      this._npc.__get__clip().action("push");
      this.__set__cameraTarget(this._npc.clip);
      this.__set__blockInput(true);
      super.__get__timer().setTimer(1, Delegate.create(this, this.sayCanLine));
   }
   function sayCanLine()
   {
      _root.manualSay(this._npc.__get__clip(), "That should keep you out!");
      this._npc.__get__clip().sayFunction = Delegate.create(this, this.moveToStage8);
   }
   function moveToStage8()
   {
      delete this._npc.__get__clip().sayFunction;
      this.npcTarget._x = 1420;
      this.npcTarget._y = 526;
      this.__set__blockInput(false);
      this.__set__cameraTarget(this._player);
      this._npc.__get__clip().clickClipTarget(this.npcTarget);
      this._npc.__get__clip().reachedTargetFunction = Delegate.create(this, this.setNpcLeft);
      this.currStage = 8;
      this.gasLanding.onEnterFrame = Delegate.create(this, this.checkStage8);
   }
   function turnOffSystemA()
   {
      this.stopSystemA();
      this.systemAOn = false;
      this.floatingALanding.onEnterFrame = Delegate.create(this, this.dropFloatingA);
   }
   function dropFloatingA()
   {
      if(this.__get__sceneContainer().floatingA._y < 1106)
      {
         this.floatingALanding._y += 5;
         this.__get__sceneContainer().floatingA._y += 5;
      }
      else if(this.__get__sceneContainer().floatingA._rotation > -12)
      {
         this.__get__sceneContainer().floatingA._rotation -= 2;
      }
      else
      {
         this.floatingALanding._rotation = -12;
         this.__get__sceneContainer().floatingA._rotation = -12;
         this.floatingALanding._x = 1660;
         this.__get__sceneContainer().floatingA._x = 1525;
         this.floatingALanding._y = 1077;
         this.__get__sceneContainer().floatingA._y = 1106;
         delete this.floatingALanding.onEnterFrame;
      }
   }
   function checkStage8()
   {
      if(this._player.__get__clip().currentHit == this.gasLanding)
      {
         this.__set__blockInput(true);
         this._npc.__get__clip()._xscale = 100;
         delete this.gasLanding.onEnterFrame;
         this.stage8_2();
      }
   }
   function stage8_2()
   {
      this.__set__cameraTarget(this._player);
      _root.manualSay(this._player.__get__clip(), "Gotcha, you're trapped now!");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.stage8_3);
   }
   function stage8_3()
   {
      this.__set__cameraTarget(this._npc);
      _root.camera.scene.char.avatar.itemFrame = 1;
      _root.camera.scene.char.avatar.setParts();
      _root.camera.scene.char.avatar.savePartsToSO();
      _root.manualSay(this._npc.__get__clip(), "Not quite!");
      this._npc.__get__clip().sayFunction = Delegate.create(this, this.stage8_4);
   }
   function stage8_4()
   {
      this._npc.__get__clip().clickClipTarget(this.mainLanding);
      this._npc.__get__clip().reachedTargetFunction = Delegate.create(this, this.completeStage8);
      super.__get__timer().setTimer(1.8, Delegate.create(this, this.resetCameraTarget));
   }
   function resetCameraTarget()
   {
      this.__set__cameraTarget(this._player);
   }
   function completeStage8()
   {
      this.currStage = 9;
      this._npc.__get__clip()._x = 2043;
      this._npc.__get__clip().targetX = 2043;
      this._npc.__get__clip().action("dizzy");
      this.baseballCard._visible = true;
      delete this._npc.__get__clip().reachedTargetFunction;
      this._player.moveToPoint(new flash.geom.Point(this.mainLanding._x - 100, this.mainLanding._y - 150));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.stage9));
   }
   function stage9()
   {
      this.__set__cameraTarget(this.baseballCard);
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      this.__set__blockInput(true);
      this._player.__get__clip().avatar.action("dizzystart");
      super.__get__timer().setTimer(2, Delegate.create(this, this.stage9_1));
   }
   function stage9_1()
   {
      this._npc.__get__clip()._xscale = 100;
      this.stage9_3();
   }
   function stage9_3()
   {
      _root.manualSay(this._player.__get__clip(), "Looks like you\ndropped something.");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.stage9_4);
   }
   function stage9_4()
   {
      delete this._player.__get__clip().sayFunction;
      this._player.__get__clip().clickClipTarget(this.baseballCard);
      this.baseballCard.targetFunction = Delegate.create(this, this.awardBaseballCard);
   }
   function awardBaseballCard()
   {
      this.baseballCard._visible = false;
      _root.pickedItem = this.baseballCardNum;
      _root.popup("getcard.swf");
      super.__get__timer().setTimer(3, Delegate.create(this, this.stage9_5));
   }
   function stage9_5()
   {
      _root.manualSay(this._npc.__get__clip(), "Hey, give that back!\nI stole it fair and square!");
      this._npc.__get__clip().sayFunction = Delegate.create(this, this.stage9_6);
   }
   function stage9_6()
   {
      delete this._npc.__get__clip().sayFunction;
      this._npc.__get__clip().clickClipTarget(this._player.__get__clip());
      this.mainLanding.onEnterFrame = Delegate.create(this, this.checkFight);
   }
   function checkFight()
   {
      if(this._npc.__get__clip()._x < this._player.__get__clip()._x + 10)
      {
         this.stage9_7();
         delete this.mainLanding.onEnterFrame;
      }
   }
   function stage9_7()
   {
      this.mainVent.speed = 5;
      this.mainVent.onEnterFrame = Delegate.create(this, this.dropMainVent);
      this.__get__sceneContainer().bg.swapDepths(this.__get__sceneContainer().fg);
      this._npc.__get__clip().platformOff();
      this._player.__get__clip().platformOff();
      this._npc.knockBack(-1, -20, 5, "");
      this._player.knockBack(-1, -20, 5, "");
      this.mainLanding.id = "nohit";
      this._player.__get__clip().avatar.completeEvent("nightwatch_fellThroughVent");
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
         this._player.__get__clip().loadScene("MallMiddle", 1590, 550, "NightWatch");
         delete this.mainVent.onEnterFrame;
      }
   }
   function stopSystemA()
   {
      this.__get__sceneContainer().turbineA.gotoAndStop(1);
      this.__get__sceneContainer().fanA1.gotoAndStop(1);
      this.__get__sceneContainer().fanA2.gotoAndStop(1);
      this.__get__sceneContainer().vertFanA.id = "nohit";
   }
   function setNpcRight()
   {
      this._npc.__get__clip()._xscale = -100;
   }
   function setNpcLeft()
   {
      this._npc.__get__clip()._xscale = 100;
   }
   function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
   }
}
