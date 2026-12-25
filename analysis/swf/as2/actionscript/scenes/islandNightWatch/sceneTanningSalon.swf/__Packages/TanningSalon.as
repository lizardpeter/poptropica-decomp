class TanningSalon extends NightWatchScene
{
   var _alpha;
   var _npc;
   var _player;
   var _x;
   var _xscale;
   var _y;
   var _yscale;
   var attachMovie;
   var by;
   var getNextHighestDepth;
   var lastX;
   var mag;
   var maxMag;
   var playerScale;
   var removeMovieClip;
   var sharedContent;
   var skinColor;
   var t;
   var tanColor;
   var counter = 0;
   var jumped = false;
   var CARD_ID = 8;
   var collectCard = false;
   var bedOff = true;
   function TanningSalon(container, base)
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
      super.baseGround = 540;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Tanning Salon";
      super.roomNo = 782;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._npc = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,16411154,15264243,"casual",265,"nw_tan","nw_tan2","wwslouch01","nw_tan2","nw_tan2",1,1,1,1),[0,0,0,0]);
      super.characterManager.load();
      caurina.transitions.properties.ColorShortcuts.init();
      super.sceneContainer.sprayTan = Delegate.create(this,this.sprayTan);
   }
   function initChars()
   {
      super.initChars();
      this._npc.clip.isMasked = true;
      this._npc.clip._rotation = -90;
      this._npc.clip._xscale = -100;
      this._npc.clip.avatar._y = this._npc.clip.avatarStartY += 50;
      this._npc.clip.avatar._x -= 70;
      this._npc.clip.action("sit");
      this._npc.clip.setMask(super.sceneContainer.mask_mc);
      super.sceneContainer.smoke_mc.setMask(super.sceneContainer.mask_mc2);
      this._npc.clip.interaction = "phrase";
      this._npc.clip.talkyText = "Just a few more minutes,\non â€œsimmer,â€ please.";
      super.base.nextFrame();
   }
   function init()
   {
      this.skinColor = this._player.look.skinColor;
      this.lastX = this._player.clip._x;
      super.sceneContainer.bonusCard._visible = false;
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.update);
      super.sceneContainer.screen.onRollOver = _root.useArrow;
      super.sceneContainer.screen.onRelease = Delegate.create(this,this.screenOnRelease);
      super.sceneContainer.spf.onRollOver = _root.useArrow;
      super.sceneContainer.spf.onRelease = Delegate.create(this,this.spfOnRelease);
      super.sceneContainer.bed0.lid.gotoAndStop("on");
      super.sceneContainer.bed0.dial.gotoAndStop(10);
      super.sceneContainer.bed0.hit.onRollOver = _root.useArrow;
      super.sceneContainer.bed0.panel.onRollOver = _root.useArrow;
      super.sceneContainer.bed1.hit.onRollOver = _root.useArrow;
      super.sceneContainer.bed1.panel.onRollOver = _root.useArrow;
      super.sceneContainer.bed0.hit.onRelease = Delegate.create(this,this.openLid0);
      super.sceneContainer.bed0.panel.onRelease = Delegate.create(this,this.goDial0);
      super.sceneContainer.bed1.hit.onRelease = Delegate.create(this,this.openLid1);
      super.sceneContainer.bed1.panel.onRelease = Delegate.create(this,this.goDial1);
      this.playerScale = this._player.clip.charScale;
      super.sceneContainer.spray_mask._visible = false;
      this.setupBottles();
      if(super.avatar.checkEvent("nightwatch_startedBonusQuest") && !super.avatar.checkEvent("nightwatch_completedBonusQuest"))
      {
         super.sceneContainer.onBonusQuestLoaded = Delegate.create(this,this.bonusQuestLoaded);
         this.sharedContent.loadBonusQuest();
      }
      else
      {
         super.sceneContainer.bonusCard._visible = false;
         this.collectCard = false;
      }
      if(super.sceneContainer.sharedContent.alertStage == 5 && super.avatar.checkEvent("nightwatch_sawSnakeInGadget") && !super.avatar.checkEvent("nightwatch_sawSnakeInTanning") && !this.jumped)
      {
         super.sceneContainer.bed1.by = super.sceneContainer.bed1._y;
         super.sceneContainer.bed1.t = random(3);
         super.sceneContainer.bed1.maxMag = super.sceneContainer.bed1.mag = 6;
         super.sceneContainer.bed1.onEnterFrame = function()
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
         super.sceneContainer.bonusCard._visible = false;
         this.collectCard = false;
      }
      else
      {
         super.sceneContainer.bonusCard._visible = true;
         this.collectCard = true;
         super.sceneContainer.bed1.lid.gotoAndStop("on");
         super.sceneContainer.bed1.dial.gotoAndStop(15);
         this.bedOff = false;
         super.sceneContainer.bed1.dial.onEnterFrame = Delegate.create(this,this.startDialCheck);
      }
   }
   function startDialCheck()
   {
      if(super.sceneContainer.bed1.dial._currentframe == 1)
      {
         delete super.sceneContainer.bed1.dial.onEnterFrame;
         super.sceneContainer.bed1.lid.gotoAndPlay("turningoff");
         this.bedOff = true;
      }
   }
   function openLid0()
   {
      this._player.moveToPoint(new flash.geom.Point(620,540));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.openBed0));
   }
   function openBed0()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      if(super.sceneContainer.sharedContent.alertStage == 3)
      {
         super.sceneContainer.bed0.gotoAndPlay(2);
         super.sceneContainer.mask_mc.gotoAndPlay(2);
         super.sceneContainer.mask_mc2.gotoAndPlay(2);
         this.startSmoke();
         super.timer.setTimer(0.25,Delegate.create(this,this.npcSpeak));
         _root.takeClick._visible = true;
      }
      else
      {
         _root.manualSay(this._player.clip,"Someone is in there.");
      }
   }
   function npcSpeak()
   {
      if(this._player.clip._xscale < 0)
      {
         this._player.clip._xscale = - this._player.clip._xscale;
      }
      _root.manualSay(this._player.clip,"The mall is closed, ma\'am!");
      this._player.clip.sayFunction = Delegate.create(this,this.npcAnswer);
   }
   function npcAnswer()
   {
      _root.manualSay(this._npc.clip,"Just a few more minutes,\non \"simmer,\" please.");
      this._npc.clip.sayFunction = Delegate.create(this,this.npcClicked);
   }
   function npcClicked()
   {
      this._npc.clip.action("sit");
      delete super.sceneContainer.smoke_mc.onEnterFrame;
      super.sceneContainer.bed0.gotoAndPlay("close");
      super.sceneContainer.mask_mc.gotoAndPlay("close");
      super.sceneContainer.mask_mc2.gotoAndPlay("close");
      super.avatar.completeEvent("nightwatch_sawTanningLady");
      super.avatar.completeEvent("nightwatch_alert3_sp");
      _root.takeClick._visible = false;
   }
   function startSmoke()
   {
      super.sceneContainer.smoke_mc.onEnterFrame = function()
      {
         var _loc3_ = this.getNextHighestDepth();
         var _loc2_ = this.attachMovie("aPuff","aPuff" + _loc3_,_loc3_);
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
      this._player.moveToPoint(new flash.geom.Point(674,540));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.noDial));
   }
   function goDial1()
   {
      this._player.moveToPoint(new flash.geom.Point(903,540));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.moveDial));
   }
   function noDial()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      this._player.clip._xscale = this.playerScale;
      _root.manualSay(this._player.clip,"I can\'t change it,\nit is being used.");
   }
   function moveDial()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      this._player.clip._xscale = this.playerScale;
      super.sceneContainer.bed1.dial.enabled = false;
      super.sceneContainer.bed1.dial.play();
   }
   function openLid1()
   {
      _root.takeClick._visible = true;
      this._player.moveToPoint(new flash.geom.Point(778,540));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.openBed1));
   }
   function openBed1()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      if(this.collectCard == true)
      {
         if(this.bedOff == true)
         {
            _root.takeClick._visible = true;
            this.collectCard = false;
            super.sceneContainer.bed1.gotoAndPlay(2);
            this.sharedContent.getBonusInterface().collectCard(this.CARD_ID,super.sceneContainer.bonusCard);
            super.timer.setTimer(2,Delegate.create(this,this.closeBedSnake));
         }
         else
         {
            _root.manualSay(this._player.clip,"I can\'t open it, it\'s too hot.");
            _root.takeClick._visible = false;
         }
      }
      else
      {
         super.sceneContainer.bed1.gotoAndPlay(2);
         if(super.sceneContainer.sharedContent.alertStage == 5 && super.avatar.checkEvent("nightwatch_sawSnakeInGadget") && !super.avatar.checkEvent("nightwatch_sawSnakeInTanning") && !this.jumped)
         {
            super.sceneContainer.bed1.snake._visible = true;
            super.sceneContainer.bed1.snake.gotoAndPlay(2);
            super.avatar.completeEvent("nightwatch_sawSnakeInTanning");
            super.timer.setTimer(2,Delegate.create(this,this.closeBedSnake));
            _root.takeClick._visible = true;
            this.jumped = true;
            delete super.sceneContainer.bed1.onEnterFrame;
         }
         else
         {
            super.timer.setTimer(0.25,Delegate.create(this,this.enterBed));
         }
      }
   }
   function closeBedSnake()
   {
      super.sceneContainer.bed1.gotoAndPlay("close");
      _root.takeClick._visible = false;
   }
   function enterBed()
   {
      super.sceneContainer.mask_char.gotoAndStop("up");
      this._player.clip.setMask(super.sceneContainer.mask_char);
      this._player.clip._rotation = -105;
      this._player.clip._xscale = -100;
      this._player.clip._yscale = 100;
      this._player.clip.avatar._y = this._player.clip.avatarStartY += 50;
      this._player.clip.avatar._x -= 70;
      this._player.clip.action("sit");
      this._player.x = 778;
      super.timer.setTimer(0.25,Delegate.create(this,this.closeBed1));
   }
   function closeBed1()
   {
      super.sceneContainer.mask_char.gotoAndPlay("close");
      super.sceneContainer.bed1.gotoAndPlay("close");
      super.sceneContainer.bed1.lid.gotoAndPlay("turningon");
      super.timer.setTimer(5,Delegate.create(this,this.reopenBed1));
   }
   function reopenBed1()
   {
      switch(super.sceneContainer.bed1.dial._currentframe)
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
      }
      this._player.clip.avatar.head.eyes.gotoAndStop("open");
      this._player.look.skinColor = this.tanColor;
      this._player.updateLook();
      super.sceneContainer.mask_char.gotoAndPlay("open");
      super.sceneContainer.bed1.gotoAndPlay("open");
      super.sceneContainer.bed1.lid.gotoAndPlay("turningoff");
      super.timer.setTimer(0.5,Delegate.create(this,this.finishBedTan));
   }
   function finishBedTan()
   {
      this._player.clip.setMask(null);
      this._player.clip._rotation = 0;
      this._player.clip._xscale = this._player.clip._yscale = this.playerScale;
      this._player.clip.avatar._y = this._player.clip.avatarStartY -= 50;
      this._player.clip.avatar._x += 70;
      this._player.clip.action("stand");
      this._player.x = 810;
      super.sceneContainer.mask_char.gotoAndStop(1);
      super.sceneContainer.bed1.gotoAndPlay("close");
      _root.takeClick._visible = false;
   }
   function update()
   {
      var _loc3_;
      if(this._player.clip.avatar.hit.hitTest(super.sceneContainer.bc0) && this.lastX != this._player.clip._x)
      {
         if(this._player.clip._x >= super.sceneContainer.bc0._x && super.sceneContainer.bc5.swinging != true)
         {
            super.sceneContainer.bc5.swinging = true;
            _loc3_ = 0;
            while(_loc3_ <= 5)
            {
               super.sceneContainer["bc" + _loc3_]._xscale = 100;
               super.sceneContainer["bc" + _loc3_].gotoAndPlay(2);
               _loc3_ = _loc3_ + 1;
            }
         }
         else if(this._player.clip._x < super.sceneContainer.bc0._x && super.sceneContainer.bc5.swinging != true)
         {
            super.sceneContainer.bc5.swinging = true;
            _loc3_ = 0;
            while(_loc3_ <= 5)
            {
               super.sceneContainer["bc" + _loc3_]._xscale = -100;
               super.sceneContainer["bc" + _loc3_].gotoAndPlay(2);
               _loc3_ = _loc3_ + 1;
            }
         }
      }
      this.lastX = this._player.clip._x;
   }
   function setupBottles()
   {
      var _loc4_ = 0;
      var _loc0_;
      var _loc5_;
      while(_loc4_ <= 11)
      {
         super.sceneContainer["b" + _loc4_].onRollOver = _root.useArrow;
         _loc5_ = super.sceneContainer["b" + _loc4_].onRelease = Delegate.create(this,this.bottleOnRelease);
         _loc5_.id = _loc4_;
         _loc4_ = _loc4_ + 1;
      }
   }
   function bottleOnRelease()
   {
      var _loc3_ = arguments.caller.id;
      super.sceneContainer["b" + _loc3_].gotoAndPlay(2);
   }
   function spfOnRelease()
   {
      _root.takeClick._visible = true;
      super.sceneContainer.sliphit._y = 540;
      this._player.moveToPoint(new flash.geom.Point(1250,540));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.spillSPF));
   }
   function spillSPF()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      this._player.clip._xscale = this.playerScale;
      super.sceneContainer.spf.gotoAndPlay(2);
      delete super.sceneContainer.spf.onRollOver;
      delete super.sceneContainer.spf.onRelease;
   }
   function screenOnRelease()
   {
      super.sceneContainer.platform_mc._x = 142;
      super.popup("NightWatch/Spraytanpopup.swf",true,true);
   }
   function sprayTan()
   {
      this._player.x = 168;
      this._player.y = 519;
      this._player.clip._xscale = this.playerScale;
      _root.savedClose();
      _root.popupClose.btnClose.onRelease();
      _root.takeClick._visible = true;
      this.tanColor = _root.camera.scene.tanColor;
      super.sceneContainer.sprayer.canLoop = true;
      super.sceneContainer.screen.gotoAndPlay(2);
      super.sceneContainer.sprayer.gotoAndPlay(2);
      super.timer.setTimer(5,Delegate.create(this,this.stopTanning));
      super.sceneContainer.sprayer.spray_mc.onEnterFrame = function()
      {
         var _loc3_ = this.getNextHighestDepth();
         var _loc2_ = this.attachMovie("sPuff","sPuff" + _loc3_,_loc3_);
         _loc2_._xscale = _loc2_._yscale = Math.random() * 20;
         _loc2_._x = - Math.random() * 10;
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
      super.sceneContainer.spray_mask._visible = true;
      this._player.clip.setMask(super.sceneContainer.spray_mask);
      this._player.clip.avatar.head.eyes.gotoAndStop("closed");
   }
   function stopTanning()
   {
      super.sceneContainer.platform_mc._x = -142;
      super.sceneContainer.sprayer.canLoop = false;
      super.sceneContainer.screen.gotoAndStop(1);
      delete super.sceneContainer.sprayer.spray_mc.onEnterFrame;
      _root.takeClick._visible = false;
      this._player.clip.avatar.head.eyes.gotoAndStop("open");
      this._player.look.skinColor = this.tanColor;
      this._player.updateLook();
      super.sceneContainer.spray_mask._visible = false;
      this._player.clip.setMask(null);
   }
   function removeTan()
   {
      this.setSkinColor(this.skinColor);
   }
   function setSkinColor(clr)
   {
      caurina.transitions.Tweener.addTween(this._player.clip.avatar.hand1.skinShape,{time:10,_color:clr,delay:1});
      caurina.transitions.Tweener.addTween(this._player.clip.avatar.hand2.skinShape,{time:10,_color:clr,delay:1});
      caurina.transitions.Tweener.addTween(this._player.clip.avatar.foot1.inner.skinShape,{time:10,_color:clr,delay:1});
      caurina.transitions.Tweener.addTween(this._player.clip.avatar.foot2.inner.skinShape,{time:10,_color:clr,delay:1});
      caurina.transitions.Tweener.addTween(this._player.clip.avatar.head.headSkin.skinShape,{time:10,_color:clr,delay:1});
      caurina.transitions.Tweener.addTween(this._player.clip.avatar.body.skinShape,{time:10,_color:clr,delay:1});
      caurina.transitions.Tweener.addTween(this._player.clip.avatar.head.eyes.eyelids.skinShape,{time:10,_color:clr,delay:1});
   }
}
