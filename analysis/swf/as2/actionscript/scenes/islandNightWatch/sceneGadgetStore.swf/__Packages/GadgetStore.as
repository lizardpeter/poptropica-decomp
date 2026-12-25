class GadgetStore extends NightWatchScene
{
   var _npc;
   var _player;
   var backDoor;
   var base;
   var baseGround;
   var bathBag;
   var blockInput;
   var chair;
   var chairPlat;
   var char;
   var charger;
   var chargerNum;
   var curlingIron;
   var fishHat;
   var hibachi;
   var key;
   var keyNum;
   var phone;
   var phoneNum;
   var pillow;
   var potty;
   var pottys;
   var sceneContainer;
   var sharedContent;
   var shock;
   var shower;
   var suds;
   var toiletPaper;
   var toothbrushes;
   var umbrellas;
   var ringCount = 0;
   var shakeAmount = 0;
   var shaking = false;
   var phoneSpeed = 0;
   var hasKey = false;
   function GadgetStore(container, base)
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
      super.baseGround = 543;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Gadget Store";
      super.roomNo = 776;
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
      this._npc.clip.interaction = "phrase";
      this._npc.clip.talkyText = "Hello there.";
      super.base.nextFrame();
   }
   function init()
   {
      this.chair = super.sceneContainer.chair.chair;
      this.chairPlat = super.sceneContainer.chairPlat;
      this.phone = super.sceneContainer.phone;
      this.pillow = super.sceneContainer.pillow;
      this.shock = super.sceneContainer.shock;
      this.charger = super.sceneContainer.quickCharger;
      this.umbrellas = super.sceneContainer.umbrellas;
      this.bathBag = super.sceneContainer.bathBag;
      this.suds = super.sceneContainer.suds;
      this.pottys = super.sceneContainer.pottys;
      this.toiletPaper = super.sceneContainer.toiletPaper;
      this.hibachi = super.sceneContainer.hibachi;
      this.fishHat = super.sceneContainer.fishHat;
      this.curlingIron = super.sceneContainer.curlingIron;
      this.toothbrushes = super.sceneContainer.toothbrushes;
      this.shower = super.sceneContainer.shower;
      this.potty = super.sceneContainer.potty;
      this.key = this.sceneContainer.key;
      this.backDoor = this.sceneContainer.backDoor;
      this.key._visible = false;
      this.shock._visible = false;
      this.phone._visible = false;
      this.sceneContainer.overlay._visible = false;
      delete this._npc.clip.onRollOver;
      delete this._npc.clip.onPress;
      this._npc.clip._visible = false;
      this._npc.clip.animationFrameSuffix = "Ninja";
      this._npc.clip.maxSpeed = this._npc.clip.runMaxSpeed - 18;
      this.setupPillow();
      this.setupClickables();
      if(this.sharedContent.alertStage == 5)
      {
         if(this._player.clip.avatar.checkEvent("nightwatch_snakeIsMissing"))
         {
            if(!this._player.clip.avatar.checkEvent("nightwatch_sawSnakeInGadget"))
            {
               this.setupPotty();
            }
         }
      }
      else if(this.sharedContent.alertStage == 6 && this._player.clip.avatar.checkEvent("nightwatch_catburglarRan"))
      {
         if(this._player.clip.avatar.checkEvent("nightwatch_surprisedThief"))
         {
            if(!this._player.clip.avatar.checkItem(727))
            {
               this.setupKey();
            }
         }
         else
         {
            super.timer.setTimer(4,Delegate.create(this,this.startHide));
         }
      }
      if(this._player.clip.avatar.checkEvent("nightwatch_openedSegwayCloset"))
      {
         this.setupCharger();
      }
      else
      {
         this.setupStealing();
      }
      if(!this._player.clip.avatar.checkItem(725))
      {
         super.sceneContainer.onEnterFrame = Delegate.create(this,this.waitForPhone);
         this.setupChair();
      }
      else
      {
         this.setupChair2();
      }
   }
   function startHide()
   {
      this.blockInput = true;
      _root.manualSay(this._player.clip,"I should find somewhere\nto hide!");
      this._player.clip.sayFunction = Delegate.create(this,this.hide);
   }
   function hide()
   {
      delete this._player.clip.sayFunction;
      this._player.moveToPoint(new flash.geom.Point(1910,this.baseGround));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.duck));
   }
   function duck()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      this._player.clip._xscale = 100;
      this._player.clip.action("duck");
      super.timer.setTimer(5,Delegate.create(this,this.makeDark));
   }
   function makeDark()
   {
      this.sceneContainer.overlay._visible = true;
      super.timer.setTimer(4,Delegate.create(this,this.enterThief));
   }
   function enterThief()
   {
      this._npc.clip._visible = true;
      this._npc.clip.clickClipTarget(this.sceneContainer.thiefTarget);
      this._npc.clip.reachedTargetFunction = Delegate.create(this,this.surpriseThief);
      delete this.charger.onEnterFrame;
   }
   function surpriseThief()
   {
      this._player.clip.avatar.completeEvent("nightwatch_surprisedThief");
      this.sceneContainer.overlay._visible = false;
      this._npc.clip.animationFrameSuffix = "";
      _root.manualSay(this._npc.clip,"Ahh!");
      _root.manualSay(this._player.clip,"Ah Hah!");
      this._player.clip.action("stand");
      this._npc.clip.canRun = true;
      this._npc.clip.clickClipTarget(this.chair);
      super.timer.setTimer(2,Delegate.create(this,this.hideThief));
      super.timer.setTimer(0.6,Delegate.create(this,this.setupKey));
   }
   function setupKey()
   {
      if(this.char.avatar.checkItem(this.keyNum))
      {
         this.key._visible = false;
      }
      else
      {
         this.key._visible = true;
         this.key.funcName = "itemHit";
         this.key.item = this.keyNum;
         this.key.id = "hit";
         this.key.onRollOver = _root.useArrow;
         this.key.onRelease = Delegate.create(this,this.keyOnRelease);
      }
   }
   function keyOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(this.key._x,this.key._y));
   }
   function hideThief()
   {
      this._npc.clip._visible = false;
      delete this._npc.clip.onEnterFrame;
      this.blockInput = false;
   }
   function setupChair()
   {
      this.chair.onRollOver = _root.useArrow;
      this.chair.onRelease = Delegate.create(this,this.moveToChair);
   }
   function setupChair2()
   {
      this.chair.onRollOver = _root.useArrow;
      this.chair.onRelease = Delegate.create(this,this.jumpOnChair2);
   }
   function moveToChair()
   {
      super.blockInput = true;
      this._player.moveToPoint(new flash.geom.Point(776,543));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.phoneLine1));
   }
   function phoneLine1()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      _root.manualSay(this._player.clip,"It’s stuck in between\nthe cushions...\nI can’t reach it!");
      this.shaking = true;
      this._player.clip.sayFunction = Delegate.create(this,this.jumpOnChair);
   }
   function jumpOnChair()
   {
      delete this._player.clip.sayFunction;
      this._player.moveToPoint(new flash.geom.Point(this.chairPlat._x - 12,this.chairPlat._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.sitInChair));
   }
   function sitInChair()
   {
      this._player.clip._xscale = 100;
      super.eventManager.remove(this._player,"player","ReachedPoint");
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.sitAndShake);
      this._player.clip.action("sit");
      super.timer.setTimer(5,Delegate.create(this,this.popOutPhone));
      super.timer.setTimer(1,Delegate.create(this,this.sayAhh));
   }
   function jumpOnChair2()
   {
      this.blockInput = true;
      this._player.moveToPoint(new flash.geom.Point(this.chairPlat._x - 12,this.chairPlat._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.sitInChair2));
   }
   function sitInChair2()
   {
      this._player.clip._xscale = 100;
      super.eventManager.remove(this._player,"player","ReachedPoint");
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.sitAndShake);
      this._player.clip.action("sit");
      super.timer.setTimer(5,Delegate.create(this,this.stopChairShake));
      super.timer.setTimer(1,Delegate.create(this,this.sayAhh));
   }
   function sitAndShake()
   {
      this.shaking = true;
      if(this.chairPlat._y < 488)
      {
         this.chairPlat._y += 3;
      }
      else
      {
         this.chairPlat._y = 488;
         if(this.shakeAmount < 2)
         {
            this.shakeAmount += 0.1;
         }
      }
      this.chair._rotation = this.randRange(- this.shakeAmount,this.shakeAmount);
      this._player.clip.avatar._rotation = this.chair._rotation;
   }
   function sayAhh()
   {
      _root.manualSay(this._player.clip,"Ahhhh!");
      this._player.clip.action("sitstart");
   }
   function popOutPhone()
   {
      this.phone._xscale = this.phone._yscale = 100;
      this.phone._visible = true;
      this.phone.play();
      super.timer.setTimer(1,Delegate.create(this,this.stopChairShake));
   }
   function stopChairShake()
   {
      delete super.sceneContainer.onEnterFrame;
      this.chair._rotation = 0;
      this.blockInput = false;
      this.chair.onRelease = Delegate.create(this,this.jumpOnChair2);
      if(this._player.clip.avatar.checkItem(725))
      {
         this._player.moveToPoint(new flash.geom.Point(768,543));
      }
      else
      {
         this.setupPhone();
      }
      this.chairPlat._y = 481;
   }
   function waitForPhone()
   {
      if(Math.abs(764 - this._player.x) < 200)
      {
         this.ringPhone();
         delete super.sceneContainer.onEnterFrame;
      }
   }
   function ringPhone()
   {
      if(!this.shaking)
      {
         if(this.ringCount < 3)
         {
            this.ringCount++;
            _root.showSound("ring",769,448);
            super.timer.setTimer(2,Delegate.create(this,this.ringPhone));
         }
         else
         {
            this.ringCount = 0;
         }
      }
      else
      {
         this.ringCount = 0;
      }
   }
   function setupPhone()
   {
      if(this.char.avatar.checkItem(this.phoneNum))
      {
         this.phone._visible = false;
      }
      else
      {
         this.phone.funcName = "itemHit";
         this.phone.item = this.phoneNum;
         this.phone.id = "hit";
         this.phone.onRollOver = _root.useArrow;
         this.phone.onRelease = Delegate.create(this,this.phoneOnRelease);
         this.phone.onRelease();
      }
   }
   function phoneOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(950,543));
      super.timer.setTimer(4,Delegate.create(this,this.launchFirstPhoneConversation));
   }
   function launchFirstPhoneConversation()
   {
      this.sharedContent.incomingCallEvent("securityGuard","foundPhone");
   }
   function setupCharger()
   {
      if(this._player.clip.avatar.checkItem(this.chargerNum) || this._player.clip.avatar.checkEvent("nightwatch_chargedSegway"))
      {
         this.charger._visible = false;
      }
      else
      {
         this.charger.onRollOver = _root.useArrow;
         this.charger.onRelease = Delegate.create(this,this.chargerOnRelease);
      }
   }
   function chargerOnRelease()
   {
      this.blockInput = true;
      _root.manualSay(this._player.clip,"Well, I’m on official\nbusiness, after all.");
      this._player.clip.sayFunction = Delegate.create(this,this.getCharger);
   }
   function getCharger()
   {
      delete this._player.clip.sayFunction;
      this.charger.funcName = "itemHit";
      this.charger.item = this.chargerNum;
      this.charger.id = "hit";
      this._player.moveToPoint(new flash.geom.Point(this.charger._x,this.charger._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.gotCharger));
   }
   function gotCharger()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      this.blockInput = false;
   }
   function setupStealing()
   {
      this.charger.onRollOver = _root.useArrow;
      this.charger.onRelease = Delegate.create(this,this.stealingOnRelease);
   }
   function stealingOnRelease()
   {
      _root.manualSay(this._player.clip,"That would be stealing!");
   }
   function setupClickables()
   {
      this.umbrellas.onRollOver = this.base.useArrow;
      this.umbrellas.onRelease = Delegate.create(this,this.umbrellasOnRelease);
      this.bathBag.onRollOver = this.base.useArrow;
      this.bathBag.onRelease = Delegate.create(this,this.bathBagOnRelease);
      this.suds.onRollOver = this.base.useArrow;
      this.suds.onRelease = Delegate.create(this,this.sudsOnRelease);
      this.pottys.onRollOver = this.base.useArrow;
      this.pottys.onRelease = Delegate.create(this,this.pottysOnRelease);
      this.toiletPaper.onRollOver = this.base.useArrow;
      this.toiletPaper.onRelease = Delegate.create(this,this.toiletPaperOnRelease);
      this.hibachi.onRollOver = this.base.useArrow;
      this.hibachi.onRelease = Delegate.create(this,this.hibachiOnRelease);
      this.fishHat.onRollOver = this.base.useArrow;
      this.fishHat.onRelease = Delegate.create(this,this.fishHatOnRelease);
      this.curlingIron.onRollOver = this.base.useArrow;
      this.curlingIron.onRelease = Delegate.create(this,this.curlingIronOnRelease);
      this.toothbrushes.onRollOver = this.base.useArrow;
      this.toothbrushes.onRelease = Delegate.create(this,this.toothbrushesOnRelease);
      this.backDoor.onRollOver = Delegate.create(this,this.backDoorOnRollOver);
      this.backDoor.onRelease = Delegate.create(this,this.backDoorOnRelease);
   }
   function backDoorOnRollOver()
   {
      if(this.hasKey)
      {
         this.base.useArrow();
      }
      else if(this._player.clip.avatar.checkItem(727))
      {
         this.hasKey = true;
         this.base.useArrow();
      }
   }
   function backDoorOnRelease()
   {
      if(this.hasKey)
      {
         _root.manualSay(this._player.clip,"The key doesn\'t fit.\nIt must unlock a\ndifferent door.");
      }
      else if(this._player.clip.avatar.checkItem(727))
      {
         this.hasKey = true;
         _root.manualSay(this._player.clip,"The key doesn\'t fit.\nIt must unlock a\ndifferent door.");
      }
   }
   function setupPotty()
   {
      delete this.pottys.onRollOver;
      delete this.pottys.onRelease;
      this.potty.onEnterFrame = Delegate.create(this,this.pottyShake);
      this.potty.onRollOver = this.base.useArrow;
      this.potty.onRelease = Delegate.create(this,this.pottyOnRelease);
   }
   function pottyShake()
   {
      this.potty._rotation = this.randRange(-2,2);
   }
   function pottyOnRelease()
   {
      delete this.potty.onEnterFrame;
      this.potty._rotation = 0;
      this.blockInput = true;
      _root.manualSay(this._player.clip,"AHH!");
      this._player.moveToPoint(new flash.geom.Point(1050,455));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.saySnakeLine));
      this.potty.play();
      this.potty.door.gotoAndPlay("open");
   }
   function saySnakeLine()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      _root.manualSay(this._player.clip,"I do not like that thing!");
      this._player.clip.sayFunction = Delegate.create(this,this.resetPottys);
      this._player.clip._xscale = -100;
   }
   function resetPottys()
   {
      delete this._player.clip.sayFunction;
      this._player.clip.avatar.completeEvent("nightwatch_sawSnakeInGadget");
      delete this.potty.onRollOver;
      delete this.potty.onRelease;
      this.pottys.onRollOver = this.base.useArrow;
      this.pottys.onRelease = Delegate.create(this,this.pottysOnRelease);
      this.blockInput = false;
   }
   function umbrellasOnRelease()
   {
      _root.manualSay(this._player.clip,"Stainless Steel? These must\nweigh more than me!");
   }
   function bathBagOnRelease()
   {
      _root.manualSay(this._player.clip,"I hope you\'re not\nclaustrophobic...");
   }
   function sudsOnRelease()
   {
      _root.manualSay(this._player.clip,"I wish my mom would\nhave washed my mouth out\nwith these...");
   }
   function pottysOnRelease()
   {
      _root.manualSay(this._player.clip,"Uh... no...");
   }
   function toiletPaperOnRelease()
   {
      _root.manualSay(this._player.clip,"Hello toilet paper...\ncome in toilet paper...");
      this.toiletPaper.play();
   }
   function hibachiOnRelease()
   {
      _root.manualSay(this._player.clip,"I could roast peanuts\none at a time...");
   }
   function fishHatOnRelease()
   {
      _root.manualSay(this._player.clip,"Here\'s one I wouldn\'t\nhave thought of.");
   }
   function curlingIronOnRelease()
   {
      _root.manualSay(this._player.clip,"I actually know someone\nwho could use this.");
   }
   function toothbrushesOnRelease()
   {
      _root.manualSay(this._player.clip,"What if you had braces?");
   }
   function setupPillow()
   {
      this.pillow.onRollOver = _root.useArrow;
      this.pillow.onRelease = Delegate.create(this,this.pillowOnRelease);
   }
   function pillowOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(this.pillow._x,this.pillow._y));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.pillowZap));
   }
   function pillowZap()
   {
      super.eventManager.remove(this._player,"player","ReachedPoint");
      if(this._player.clip._xscale > 0)
      {
         this._player.knockBack(35,-20,5,"none");
      }
      else
      {
         this._player.knockBack(-35,-20,5,"none");
      }
      this.shock._visible = true;
      super.timer.setTimer(1,Delegate.create(this,this.stopPillowShock));
   }
   function stopPillowShock()
   {
      this.shock._visible = false;
   }
   function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
   }
}
