class TanningSalon extends NightWatchScene
{
   var counter = 0;
   var jumped = false;
   var CARD_ID = 8;
   var collectCard = false;
   var bedOff = true;
   function TanningSalon(container, base) /*: 4 3 2 */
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
      super.__set__baseGround(540);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Tanning Salon");
      super.__set__roomNo(782);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._npc = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 16411154, 15264243, "casual", 265, "nw_tan", "nw_tan2", "wwslouch01", "nw_tan2", "nw_tan2", 1, 1, 1, 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
      caurina.transitions.properties.ColorShortcuts.init();
      super.__get__sceneContainer().sprayTan = Delegate.create(this, this.sprayTan);
   }
   function initChars()
   {
      super.initChars();
      this._npc.__get__clip().isMasked = true;
      this._npc.__get__clip()._rotation = -90;
      this._npc.__get__clip()._xscale = -100;
      this._npc.__get__clip().avatar._y = this._npc.__get__clip().avatarStartY += 50;
      this._npc.__get__clip().avatar._x -= 70;
      this._npc.__get__clip().action("sit");
      this._npc.__get__clip().setMask(super.__get__sceneContainer().mask_mc);
      super.__get__sceneContainer().smoke_mc.setMask(super.__get__sceneContainer().mask_mc2);
      this._npc.__get__clip().interaction = "phrase";
      this._npc.__get__clip().talkyText = "Just a few more minutes,\non â€œsimmer,â€ please.";
      super.__get__base().nextFrame();
   }
   function init()
   {
      this.skinColor = this._player.__get__look().skinColor;
      this.lastX = this._player.__get__clip()._x;
      super.__get__sceneContainer().bonusCard._visible = false;
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.update);
      super.__get__sceneContainer().screen.onRollOver = _root.useArrow;
      super.__get__sceneContainer().screen.onRelease = Delegate.create(this, this.screenOnRelease);
      super.__get__sceneContainer().spf.onRollOver = _root.useArrow;
      super.__get__sceneContainer().spf.onRelease = Delegate.create(this, this.spfOnRelease);
      super.__get__sceneContainer().bed0.lid.gotoAndStop("on");
      super.__get__sceneContainer().bed0.dial.gotoAndStop(10);
      super.__get__sceneContainer().bed0.hit.onRollOver = _root.useArrow;
      super.__get__sceneContainer().bed0.panel.onRollOver = _root.useArrow;
      super.__get__sceneContainer().bed1.hit.onRollOver = _root.useArrow;
      super.__get__sceneContainer().bed1.panel.onRollOver = _root.useArrow;
      super.__get__sceneContainer().bed0.hit.onRelease = Delegate.create(this, this.openLid0);
      super.__get__sceneContainer().bed0.panel.onRelease = Delegate.create(this, this.goDial0);
      super.__get__sceneContainer().bed1.hit.onRelease = Delegate.create(this, this.openLid1);
      super.__get__sceneContainer().bed1.panel.onRelease = Delegate.create(this, this.goDial1);
      this.playerScale = this._player.__get__clip().charScale;
      super.__get__sceneContainer().spray_mask._visible = false;
      this.setupBottles();
      if(super.__get__avatar().checkEvent("nightwatch_startedBonusQuest") && !super.__get__avatar().checkEvent("nightwatch_completedBonusQuest"))
      {
         super.__get__sceneContainer().onBonusQuestLoaded = Delegate.create(this, this.bonusQuestLoaded);
         this.sharedContent.loadBonusQuest();
      }
      else
      {
         super.__get__sceneContainer().bonusCard._visible = false;
         this.collectCard = false;
      }
      if(super.__get__sceneContainer().sharedContent.alertStage == 5 && super.__get__avatar().checkEvent("nightwatch_sawSnakeInGadget") && !super.__get__avatar().checkEvent("nightwatch_sawSnakeInTanning") && !this.jumped)
      {
         super.__get__sceneContainer().bed1.by = super.__get__sceneContainer().bed1._y;
         super.__get__sceneContainer().bed1.t = random(3);
         super.__get__sceneContainer().bed1.maxMag = super.__get__sceneContainer().bed1.mag = 6;
         super.__get__sceneContainer().bed1.onEnterFrame = function()
         {
            this.t += 0.7853981633974483;
            this._y = this.by - Math.abs(this.mag * Math.sin(this.t));
            this.mag -= 0.4;
            if(this.mag <= 0)
            {
               this.mag = 0;
            }
            if(this.t > 25.132741228718345)
            {
               this.t = 0;
               this.mag = this.maxMag;
            }
         };
      }
   }
   function bonusQuestLoaded(bonusInterface)
   {
      if(bonusInterface.hasCard(this.CARD_ID))
      {
         super.__get__sceneContainer().bonusCard._visible = false;
         this.collectCard = false;
      }
      else
      {
         super.__get__sceneContainer().bonusCard._visible = true;
         this.collectCard = true;
         super.__get__sceneContainer().bed1.lid.gotoAndStop("on");
         super.__get__sceneContainer().bed1.dial.gotoAndStop(15);
         this.bedOff = false;
         super.__get__sceneContainer().bed1.dial.onEnterFrame = Delegate.create(this, this.startDialCheck);
      }
   }
   function startDialCheck()
   {
      if(super.__get__sceneContainer().bed1.dial._currentframe == 1)
      {
         delete super.__get__sceneContainer().bed1.dial.onEnterFrame;
         super.__get__sceneContainer().bed1.lid.gotoAndPlay("turningoff");
         this.bedOff = true;
      }
   }
   function openLid0()
   {
      this._player.moveToPoint(new flash.geom.Point(620, 540));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.openBed0));
   }
   function openBed0()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      if(super.__get__sceneContainer().sharedContent.alertStage == 3)
      {
         super.__get__sceneContainer().bed0.gotoAndPlay(2);
         super.__get__sceneContainer().mask_mc.gotoAndPlay(2);
         super.__get__sceneContainer().mask_mc2.gotoAndPlay(2);
         this.startSmoke();
         super.__get__timer().setTimer(0.25, Delegate.create(this, this.npcSpeak));
         _root.takeClick._visible = true;
      }
      else
      {
         _root.manualSay(this._player.__get__clip(), "Someone is in there.");
      }
   }
   function npcSpeak()
   {
      if(this._player.__get__clip()._xscale < 0)
      {
         this._player.__get__clip()._xscale = -this._player.__get__clip()._xscale;
      }
      _root.manualSay(this._player.__get__clip(), "The mall is closed, ma'am!");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.npcAnswer);
   }
   function npcAnswer()
   {
      _root.manualSay(this._npc.__get__clip(), "Just a few more minutes,\non \"simmer,\" please.");
      this._npc.__get__clip().sayFunction = Delegate.create(this, this.npcClicked);
   }
   function npcClicked()
   {
      this._npc.__get__clip().action("sit");
      delete super.__get__sceneContainer().smoke_mc.onEnterFrame;
      super.__get__sceneContainer().bed0.gotoAndPlay("close");
      super.__get__sceneContainer().mask_mc.gotoAndPlay("close");
      super.__get__sceneContainer().mask_mc2.gotoAndPlay("close");
      super.__get__avatar().completeEvent("nightwatch_sawTanningLady");
      super.__get__avatar().completeEvent("nightwatch_alert3_sp");
      _root.takeClick._visible = false;
   }
   function startSmoke() /*: 5 */
   {
      super.__get__sceneContainer().smoke_mc.onEnterFrame = function()
      {
         var _loc3_ = this.getNextHighestDepth();
         var _loc2_ = this.attachMovie("aPuff", "aPuff" + _loc3_, _loc3_);
         _loc2_._xscale = _loc2_._yscale = random(40) + 60;
         _loc2_._x = random(100);
         _loc2_.onEnterFrame = function()
         {
            this._xscale = this._yscale += Math.random() * 2;
            this._alpha -= 2;
            this._y -= 3;
            this._x = this._x - Math.floor(Math.random() * 1 - 1) - Math.random() * 1;
            if(this._alpha <= 0)
            {
               this.removeMovieClip();
            }
         };
      };
   }
   function goDial0()
   {
      this._player.moveToPoint(new flash.geom.Point(674, 540));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.noDial));
   }
   function goDial1()
   {
      this._player.moveToPoint(new flash.geom.Point(903, 540));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.moveDial));
   }
   function noDial()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      this._player.__get__clip()._xscale = this.playerScale;
      _root.manualSay(this._player.__get__clip(), "I can't change it,\nit is being used.");
   }
   function moveDial()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      this._player.__get__clip()._xscale = this.playerScale;
      super.__get__sceneContainer().bed1.dial.enabled = false;
      super.__get__sceneContainer().bed1.dial.play();
   }
   function openLid1()
   {
      _root.takeClick._visible = true;
      this._player.moveToPoint(new flash.geom.Point(778, 540));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.openBed1));
   }
   function openBed1()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      if(this.collectCard == true)
      {
         if(this.bedOff == true)
         {
            _root.takeClick._visible = true;
            this.collectCard = false;
            super.__get__sceneContainer().bed1.gotoAndPlay(2);
            this.sharedContent.getBonusInterface().collectCard(this.CARD_ID, super.__get__sceneContainer().bonusCard);
            super.__get__timer().setTimer(2, Delegate.create(this, this.closeBedSnake));
         }
         else
         {
            _root.manualSay(this._player.__get__clip(), "I can't open it, it's too hot.");
            _root.takeClick._visible = false;
         }
      }
      else
      {
         super.__get__sceneContainer().bed1.gotoAndPlay(2);
         if(super.__get__sceneContainer().sharedContent.alertStage == 5 && super.__get__avatar().checkEvent("nightwatch_sawSnakeInGadget") && !super.__get__avatar().checkEvent("nightwatch_sawSnakeInTanning") && !this.jumped)
         {
            super.__get__sceneContainer().bed1.snake._visible = true;
            super.__get__sceneContainer().bed1.snake.gotoAndPlay(2);
            super.__get__avatar().completeEvent("nightwatch_sawSnakeInTanning");
            super.__get__timer().setTimer(2, Delegate.create(this, this.closeBedSnake));
            _root.takeClick._visible = true;
            this.jumped = true;
            delete super.__get__sceneContainer().bed1.onEnterFrame;
         }
         else
         {
            super.__get__timer().setTimer(0.25, Delegate.create(this, this.enterBed));
         }
      }
   }
   function closeBedSnake()
   {
      super.__get__sceneContainer().bed1.gotoAndPlay("close");
      _root.takeClick._visible = false;
   }
   function enterBed()
   {
      super.__get__sceneContainer().mask_char.gotoAndStop("up");
      this._player.__get__clip().setMask(super.__get__sceneContainer().mask_char);
      this._player.__get__clip()._rotation = -105;
      this._player.__get__clip()._xscale = -100;
      this._player.__get__clip()._yscale = 100;
      this._player.__get__clip().avatar._y = this._player.__get__clip().avatarStartY += 50;
      this._player.__get__clip().avatar._x -= 70;
      this._player.__get__clip().action("sit");
      this._player.__set__x(778);
      super.__get__timer().setTimer(0.25, Delegate.create(this, this.closeBed1));
   }
   function closeBed1()
   {
      super.__get__sceneContainer().mask_char.gotoAndPlay("close");
      super.__get__sceneContainer().bed1.gotoAndPlay("close");
      super.__get__sceneContainer().bed1.lid.gotoAndPlay("turningon");
      super.__get__timer().setTimer(5, Delegate.create(this, this.reopenBed1));
   }
   function reopenBed1()
   {
      switch(super.__get__sceneContainer().bed1.dial._currentframe)
      {
         case 1:
            this.tanColor = 14339680;
            break;
         case 5:
            this.tanColor = 14333792;
            break;
         case 10:
            this.tanColor = 15684672;
            break;
         case 15:
            this.tanColor = 12862773;
            break;
         case 20:
            this.tanColor = 15684672;
            break;
         case 25:
            this.tanColor = 14333792;
            break;
      }
      this._player.__get__clip().avatar.head.eyes.gotoAndStop("open");
      this._player.__get__look().__set__skinColor(this.tanColor);
      this._player.updateLook();
      super.__get__sceneContainer().mask_char.gotoAndPlay("open");
      super.__get__sceneContainer().bed1.gotoAndPlay("open");
      super.__get__sceneContainer().bed1.lid.gotoAndPlay("turningoff");
      super.__get__timer().setTimer(0.5, Delegate.create(this, this.finishBedTan));
   }
   function finishBedTan()
   {
      this._player.__get__clip().setMask(null);
      this._player.__get__clip()._rotation = 0;
      this._player.__get__clip()._xscale = this._player.__get__clip()._yscale = this.playerScale;
      this._player.__get__clip().avatar._y = this._player.__get__clip().avatarStartY -= 50;
      this._player.__get__clip().avatar._x += 70;
      this._player.__get__clip().action("stand");
      this._player.__set__x(810);
      super.__get__sceneContainer().mask_char.gotoAndStop(1);
      super.__get__sceneContainer().bed1.gotoAndPlay("close");
      _root.takeClick._visible = false;
   }
   function update()
   {
      if(this._player.__get__clip().avatar.hit.hitTest(super.__get__sceneContainer().bc0) && this.lastX != this._player.__get__clip()._x)
      {
         if(this._player.__get__clip()._x >= super.__get__sceneContainer().bc0._x && super.__get__sceneContainer().bc5.swinging != true)
         {
            super.__get__sceneContainer().bc5.swinging = true;
            for(_loc3_ = 0; _loc3_ <= 5; _loc3_++)
            {
               super.__get__sceneContainer()["bc" + _loc3_]._xscale = 100;
               super.__get__sceneContainer()["bc" + _loc3_].gotoAndPlay(2);
            }
         }
         else if(this._player.__get__clip()._x < super.__get__sceneContainer().bc0._x && super.__get__sceneContainer().bc5.swinging != true)
         {
            super.__get__sceneContainer().bc5.swinging = true;
            for(_loc3_ = 0; _loc3_ <= 5; _loc3_++)
            {
               super.__get__sceneContainer()["bc" + _loc3_]._xscale = -100;
               super.__get__sceneContainer()["bc" + _loc3_].gotoAndPlay(2);
            }
         }
      }
      this.lastX = this._player.__get__clip()._x;
   }
   function setupBottles()
   {
      for(var _loc4_ = 0; _loc4_ <= 11; _loc4_++)
      {
         super.__get__sceneContainer()["b" + _loc4_].onRollOver = _root.useArrow;
         _loc5_ = super.__get__sceneContainer()["b" + _loc4_].onRelease = Delegate.create(this, this.bottleOnRelease);
         _loc5_.id = _loc4_;
      }
   }
   function bottleOnRelease()
   {
      var _loc3_ = arguments.caller.id;
      super.__get__sceneContainer()["b" + _loc3_].gotoAndPlay(2);
   }
   function spfOnRelease()
   {
      _root.takeClick._visible = true;
      super.__get__sceneContainer().sliphit._y = 540;
      this._player.moveToPoint(new flash.geom.Point(1250, 540));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.spillSPF));
   }
   function spillSPF()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      this._player.__get__clip()._xscale = this.playerScale;
      super.__get__sceneContainer().spf.gotoAndPlay(2);
      delete super.__get__sceneContainer().spf.onRollOver;
      delete super.__get__sceneContainer().spf.onRelease;
   }
   function screenOnRelease()
   {
      super.__get__sceneContainer().platform_mc._x = 142;
      super.popup("NightWatch/Spraytanpopup.swf", true, true);
   }
   function sprayTan() /*: 6 */
   {
      this._player.__set__x(168);
      this._player.__set__y(519);
      this._player.__get__clip()._xscale = this.playerScale;
      _root.savedClose();
      _root.popupClose.btnClose.onRelease();
      _root.takeClick._visible = true;
      this.tanColor = _root.camera.scene.tanColor;
      super.__get__sceneContainer().sprayer.canLoop = true;
      super.__get__sceneContainer().screen.gotoAndPlay(2);
      super.__get__sceneContainer().sprayer.gotoAndPlay(2);
      super.__get__timer().setTimer(5, Delegate.create(this, this.stopTanning));
      super.__get__sceneContainer().sprayer.spray_mc.onEnterFrame = function()
      {
         var _loc3_ = this.getNextHighestDepth();
         var _loc2_ = this.attachMovie("sPuff", "sPuff" + _loc3_, _loc3_);
         _loc2_._xscale = _loc2_._yscale = Math.random() * 20;
         _loc2_._x = 0 - Math.random() * 10;
         _loc2_._alpha = 40 + Math.random() * 60;
         _loc2_.onEnterFrame = function()
         {
            this._xscale = this._yscale = this._yscale + Math.random() * 20 + 20;
            this._alpha -= 5;
            this._x += 10;
            if(this._alpha <= 0)
            {
               this.removeMovieClip();
            }
         };
      };
      this.setSkinColor(this.tanColor);
      super.__get__sceneContainer().spray_mask._visible = true;
      this._player.__get__clip().setMask(super.__get__sceneContainer().spray_mask);
      this._player.__get__clip().avatar.head.eyes.gotoAndStop("closed");
   }
   function stopTanning()
   {
      super.__get__sceneContainer().platform_mc._x = -142;
      super.__get__sceneContainer().sprayer.canLoop = false;
      super.__get__sceneContainer().screen.gotoAndStop(1);
      delete super.__get__sceneContainer().sprayer.spray_mc.onEnterFrame;
      _root.takeClick._visible = false;
      this._player.__get__clip().avatar.head.eyes.gotoAndStop("open");
      this._player.__get__look().__set__skinColor(this.tanColor);
      this._player.updateLook();
      super.__get__sceneContainer().spray_mask._visible = false;
      this._player.__get__clip().setMask(null);
   }
   function removeTan()
   {
      this.setSkinColor(this.skinColor);
   }
   function setSkinColor(clr) /*: 6 2 */
   {
      caurina.transitions.Tweener.addTween(this._player.__get__clip().avatar.hand1.skinShape, {time: 10, _color: clr, delay: 1});
      caurina.transitions.Tweener.addTween(this._player.__get__clip().avatar.hand2.skinShape, {time: 10, _color: clr, delay: 1});
      caurina.transitions.Tweener.addTween(this._player.__get__clip().avatar.foot1.inner.skinShape, {time: 10, _color: clr, delay: 1});
      caurina.transitions.Tweener.addTween(this._player.__get__clip().avatar.foot2.inner.skinShape, {time: 10, _color: clr, delay: 1});
      caurina.transitions.Tweener.addTween(this._player.__get__clip().avatar.head.headSkin.skinShape, {time: 10, _color: clr, delay: 1});
      caurina.transitions.Tweener.addTween(this._player.__get__clip().avatar.body.skinShape, {time: 10, _color: clr, delay: 1});
      caurina.transitions.Tweener.addTween(this._player.__get__clip().avatar.head.eyes.eyelids.skinShape, {time: 10, _color: clr, delay: 1});
   }
}
