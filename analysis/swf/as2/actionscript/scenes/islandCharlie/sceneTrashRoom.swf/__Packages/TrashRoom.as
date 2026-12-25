class TrashRoom extends MovieClip
{
   var baseMask;
   var char;
   var char1;
   var char1Ctrl;
   var char2;
   var char2Ctrl;
   var char3;
   var char4;
   var conveyer1;
   var conveyer2;
   var conveyer3;
   var conveyer4;
   var conveyerHit1;
   var conveyerHit2;
   var conveyerHit3;
   var conveyerHit4;
   var downLimit;
   var electric1;
   var electric2;
   var fan;
   var fg;
   var fireGlow;
   var fizzyDrink;
   var furnace;
   var gumPlat;
   var hole1;
   var hole2;
   var onEnterFrame;
   var oompaStand;
   var panChar;
   var panner;
   var placeFunction;
   var powerSources;
   var pullChain1;
   var pullChain2;
   var rightLimit;
   var sizeGuide;
   var sqrlSwitch1;
   var sqrlSwitch2;
   var sqrlWheel;
   var status1;
   var status2;
   var status3;
   var status4;
   var switch1;
   var switch2;
   var talkMgr;
   var tempStand;
   var topExit;
   var trashCan;
   var trashCtrl;
   var trashHit;
   var walnut;
   var wheel;
   var wheelPlat;
   var whipCream;
   var baseGround = 836;
   var gravity = 1.5;
   var leftLimit = 0;
   var upLimit = 0;
   var roomName = "Trash Room";
   var roomNo = 727;
   function TrashRoom()
   {
      super();
      this.downLimit = Math.round(this.sizeGuide._height) + this.sizeGuide._y;
      this.rightLimit = Math.round(this.sizeGuide._width) + this.sizeGuide._x;
      _root.makeBackground();
      _root.makeForeground();
      this.fg.swapDepths(123456);
      _root.loadSceneChars(4);
      this.sizeGuide._visible = false;
      this.baseMask._visible = false;
      this.panner = new PanMgr(this,this.createEmptyMovieClip("panClip",this.getNextHighestDepth()));
      this.trashCan.groundClip = this.trashHit;
      this.initStatus();
      var _loc4_ = this.attachMovie("Furnace","furnace",this.getNextHighestDepth());
      _loc4_.init(this.fireGlow);
   }
   function init()
   {
      this.initItems();
      this.initExit();
      this.trashCtrl = new TrashCtrl(this,[this.conveyerHit1,this.conveyerHit2,this.conveyerHit3,this.conveyerHit4,this.gumPlat,this.wheelPlat],this.trashCan);
      this.initSwitches();
      this.initNpcs();
      this.pullChain1.init(mx.utils.Delegate.create(this,this.doPull1));
      this.pullChain2.init(mx.utils.Delegate.create(this,this.doPull2));
      this.conveyer1.init(this.conveyerHit1,0.5);
      this.conveyer2.init(this.conveyerHit2,0.5);
      this.conveyer3.init(this.conveyerHit3,0.5);
      this.conveyer4.init(this.conveyerHit4,0.5);
      this.fan.doStart();
      if(!this.char.avatar.checkEvent("charlie_rescuedVeruca"))
      {
         this.char._x = 191;
         this.char._y = -18;
      }
   }
   function init2()
   {
      this.char3.enterSave = this.char3.onEnterFrame;
      this.char4.enterSave = this.char4.onEnterFrame;
      delete this.char3.onEnterFrame;
      delete this.char4.onEnterFrame;
      this.conveyer1.doStart();
      this.conveyer2.doStart();
      this.conveyer3.doStart();
      this.conveyer4.doStart();
      this.char1Ctrl.doStart();
      this.char2Ctrl.doStart();
      if(this.char.avatar.checkEvent("charlie_rescuedVeruca"))
      {
         this.fan.hittable = false;
         this.onEnterFrame = this.doUpdate;
      }
      else
      {
         this.trashCtrl.addEventListener("onPlayerBurned",mx.utils.Delegate.create(this,this.playerBurned));
         this.fan.addEventListener("onFanBroke",mx.utils.Delegate.create(this,this.onFanBroke));
         _root.takeClick._visible = true;
         this.onEnterFrame = this.waitIntro;
      }
   }
   function waitIntro()
   {
      if(this.char.charState != "stand")
      {
         this.panner.waitPan(this.conveyerHit4,20,mx.utils.Delegate.create(this,this.introPanDone));
         this.onEnterFrame = this.doUpdate;
      }
      this.trashCtrl.doUpdate();
   }
   function introPanDone()
   {
      this.panner.waitPan(this.char,0,mx.utils.Delegate.create(this,this.sayIntro));
   }
   function sayIntro()
   {
      this.char.sayFunction = mx.utils.Delegate.create(this,this.introDone);
      _root.manualSay(this.char,"Uh oh! I\'d better\nfind a way to stop\nthis thing!");
   }
   function introDone()
   {
      delete this.char.sayFunction;
      _root.takeClick._visible = false;
   }
   function doUpdate()
   {
      this.trashCtrl.doUpdate();
   }
   function onFanBroke(evt)
   {
      this.fan.removeEventListener("onFanBroke",arguments.caller);
      this.killPower(this.fan);
   }
   function startWheel()
   {
      this.powerSources |= 8;
      this.status4.gotoAndStop(1);
      this.wheel.doStart(-10);
   }
   function useWalnut()
   {
      var _loc4_ = this.wheel._x - this.char._x;
      var _loc5_ = this.wheel._y - (this.char._y - 50);
      if(this.wheel.started != true || _loc4_ > 600 || _loc4_ < 0 || Math.abs(_loc5_) > 80)
      {
         _root.manualSay(this.char,"No need for a walnut\nright now.");
         return undefined;
      }
      var _loc3_ = this.attachMovie("Walnut","walnut",this.getNextHighestDepth());
      _loc3_._x = 1915;
      _loc3_._y = this.wheelPlat._y;
      _loc3_._visible = false;
      this.stopBelts();
      this.trashCtrl.stopSpawn();
      _root.takeClick._visible = true;
      this.char.airControl = this.char.mouseFollow = false;
      _loc3_.targetFunction = mx.utils.Delegate.create(this,this.arriveNut);
      this.char.clickClipTarget(_loc3_);
   }
   function arriveNut()
   {
      this.char._xscale = - this.char.charScale;
      this.char.action("place");
      this.placeFunction = this.setWalnut;
   }
   function setWalnut()
   {
      delete this.placeFunction;
      this.walnut._visible = true;
      this.sqrlWheel.gotoAndPlay("lured");
      this.status4.gotoAndStop(2);
      this.wheel.setTarget(0);
      this.char1Ctrl.resumeNormal();
      this.char2Ctrl.resumeNormal();
      this.trashCtrl.removeObj(Object(this.char1Ctrl));
      this.trashCtrl.removeObj(Object(this.char2Ctrl));
   }
   function moveChar()
   {
      var _loc2_ = this.createEmptyMovieClip("tempStand",this.getNextHighestDepth());
      _loc2_._x = this.char._x - 120;
      _loc2_._y = this.char._y;
      _loc2_.targetFunction = null;
      this.char.clickClipTarget(_loc2_);
   }
   function sayStopped()
   {
      this.walnut.removeMovieClip();
      this.tempStand.removeMovieClip();
      this.char.sayFunction = mx.utils.Delegate.create(this,this.winPan);
      this.char._xscale = - this.char.charScale;
      _root.manualSay(this.char,"That should stop\nthe incinerator.");
      this.furnace.turnOff();
   }
   function winPan()
   {
      this.char.avatar.completeEvent("charlie_rescuedVeruca");
      this.char.avatar.deleteItem(703);
      this.char1._xscale = -100;
      delete this.char.sayFunction;
      this.panner.autoRestore = this.panner.autoPause = false;
      this.panner.waitPan(this.char2,31,mx.utils.Delegate.create(this,this.doOompas));
      if(this.char1._x < this.conveyer3._x + this.conveyer3._width / 2)
      {
         this.char3._x += 1000;
         this.char4._x += 1000;
      }
      this.char3._visible = this.char4._visible = true;
      this.char3.checkHits = this.char4.checkHits = true;
      this.killSwitches();
   }
   function doOompas()
   {
      this.char3.onEnterFrame = this.char3.enterSave;
      this.char4.onEnterFrame = this.char4.enterSave;
      var _loc2_ = this.createEmptyMovieClip("oompaStand",this.getNextHighestDepth());
      _loc2_._y = this.char3._y;
      if(this.char3._x > this.char2._x)
      {
         _loc2_._x = this.char2._x + 70;
         this.char3.reachedTargetFunction = mx.utils.Delegate.create(this,this.endSeq);
         this.char3.clickClipTarget(_loc2_);
         this.char4.followPlayer(this.char3);
      }
      else
      {
         _loc2_._x = this.char1._x - 70;
         this.char4.reachedTargetFunction = mx.utils.Delegate.create(this,this.endSeq);
         this.char4.clickClipTarget(_loc2_);
         this.char3.followPlayer(this.char4);
      }
   }
   function endSeq()
   {
      this.oompaStand.removeMovieClip();
      this.talkMgr = new TalkMgr(this,this.char,this.panner);
      this.talkMgr.onTalkDone = mx.utils.Delegate.create(this,this.walkOff);
      this.talkMgr.doSequence([{char:this.char3,phrase:"Who turned her into\nsuch a brat?"},{char:this.char4,phrase:"Who\'s the culprit?\nWho did that?"},{char:this.char3,phrase:"Alas! You needn\'t\nlook so far"},{char:this.char4,phrase:"To find out who\nthese sinners are."},{char:this.char1,phrase:"I don\'t like what\nyou\'re implying."}],true);
   }
   function walkOff()
   {
      delete this.talkMgr;
      delete this.char4.reachedTargetFunction;
      delete this.char3.reachedTargetFunction;
      this.char1.clickClipTarget(this.switch1);
      this.char2.clickClipTarget(this.switch1);
      this.char3.clickClipTarget(this.switch1);
      this.char4.clickClipTarget(this.switch1);
      this.panner.waitPan(this.char,31,mx.utils.Delegate.create(this,this.resumeNormal),31);
   }
   function resumeNormal()
   {
      this.char1._visible = this.char2._visible = this.char3._visible = this.char4._visible = false;
      delete this.char1.onEnterFrame;
      delete this.char2.onEnterFrame;
      delete this.char3.onEnterFrame;
      delete this.char4.onEnterFrame;
      _root.takeClick._visible = false;
      this.panChar = this.char;
   }
   function doPull1()
   {
      this.pullChain1.setPullFunc(null);
      this.trashCtrl.startSpawn();
   }
   function doPull2()
   {
      this.trashCtrl.addGum();
   }
   function playerBurned(evt)
   {
      this.trashCtrl.removeEventListener("onPlayerBurned",arguments.caller);
      this.stopBelts();
      this.trashCtrl.stopSpawn();
      _root.takeClick._visible = true;
      this.char.airControl = false;
      this.char.mouseFollow = false;
      this.panner.waitPan(evt.target,0,mx.utils.Delegate.create(this,this.doPopup));
   }
   function setBeltSpeeds(s)
   {
      this.conveyer1.setTargetSpeed(s);
      this.conveyer2.setTargetSpeed(s);
      this.conveyer3.setTargetSpeed(s);
      this.conveyer4.setTargetSpeed(s);
   }
   function stopBelts()
   {
      this.conveyer1.setSpeed(0);
      this.conveyer2.setSpeed(0);
      this.conveyer3.setSpeed(0);
      this.conveyer4.setSpeed(0);
   }
   function doPopup()
   {
      delete this.onEnterFrame;
      _root.popup("Charlie/loseScreen.swf",false,false,true);
   }
   function doRetry()
   {
      this.char.loadScene("TrashRoom",191,-18);
   }
   function doQuit()
   {
      this.char.loadScene("NutRoom",2426,509);
   }
   function doClick()
   {
      this._parent.char.clickClipTarget(this);
   }
   function initNpcs()
   {
      this.char1.swapDepths(2000);
      this.char2.swapDepths(2001);
      this.char3.swapDepths(2002);
      this.char4.swapDepths(2003);
      this.char.swapDepths(2500);
      this.char1.interaction = this.char2.interaction = "none";
      if(this.char.avatar.checkEvent("charlie_rescuedVeruca"))
      {
         this.char1._visible = this.char2._visible = false;
      }
      else
      {
         this.char1Ctrl = new NpcCtrl(this.char1);
         this.char2Ctrl = new NpcCtrl(this.char2);
         this.trashCtrl.addObj(Object(this.char1Ctrl));
         this.trashCtrl.addObj(Object(this.char2Ctrl));
      }
   }
   function killPower(mc)
   {
      function goSqrl()
      {
         this.sqrlWheel.gotoAndPlay("wakeup");
      }
      if(mc == this.switch1)
      {
         this.powerSources -= 1;
         this.status1.nextFrame();
      }
      else if(mc == this.switch2)
      {
         this.powerSources -= 2;
         this.status2.nextFrame();
      }
      else if(mc == this.fan)
      {
         this.powerSources -= 4;
         this.status3.nextFrame();
      }
      if(this.powerSources > 0)
      {
         return undefined;
      }
      this.panner.autoPause = this.panner.autoRestore = true;
      this.panner.onPanArrive = mx.utils.Delegate.create(this,goSqrl);
      this.panner.waitPan(this.wheel,93,null);
   }
   function killSwitches()
   {
      this.switch1.doDisable();
      this.switch2.doDisable();
   }
   function initSwitches()
   {
      this.switch1.init(this.sqrlSwitch1,this.hole1,this.electric1);
      this.switch2.init(this.sqrlSwitch2,this.hole2,this.electric2);
   }
   function initExit()
   {
      this.topExit.desc = ["MazeLoop",1130,384];
      this.topExit.angle = 90;
      this.topExit.labelText = "GO UP";
      delete this.topExit.targetFunction;
      this.topExit.onRelease = this.exitClick;
   }
   function fizzyDone()
   {
      if(Math.abs(this.char._x - this.topExit._x) > 50)
      {
         return undefined;
      }
      if(this.char._y > this.topExit._y - 60)
      {
         return undefined;
      }
      this.char.exitRoom(this.topExit);
   }
   function exitClick()
   {
      if(this._parent.fizzyLifting == true)
      {
         return undefined;
      }
      _root.manualSay(this._parent.char,"I wish I had something to\nlift me up that pipe.");
   }
   function initStatus()
   {
      this.powerSources = 7;
      this.status1.gotoAndStop(1);
      this.status2.gotoAndStop(1);
      this.status3.gotoAndStop(1);
      this.status4.gotoAndStop(2);
   }
   function initItems()
   {
      if(this.char.avatar.checkItem(704))
      {
         this.whipCream._visible = false;
      }
      else
      {
         this.whipCream.onRollOver = _root.useArrow;
         this.whipCream.item = 704;
         this.whipCream.id = "hit";
         this.whipCream.funcName = "itemHit";
         this.whipCream.hit = this.whipCream;
         this.whipCream.onRelease = this.doClick;
      }
      if(this.char.avatar.checkItem(705))
      {
         this.fizzyDrink._visible = false;
      }
      else
      {
         this.fizzyDrink.onRollOver = _root.useArrow;
         this.fizzyDrink.item = 705;
         this.fizzyDrink.id = "hit";
         this.fizzyDrink.funcName = "itemHit";
         this.fizzyDrink.hit = this.fizzyDrink;
         this.fizzyDrink.onRelease = this.doClick;
      }
   }
   function initChars()
   {
      this.char.createBackPlayer();
      this.char.avatar.nextFrame();
      this.char1.createNPC(0,0,0,0,"specific",1,1,14866866,10719620,"casual","wkmrveruca02","wkmrveruca02",1,"wkmrveruca02","wkmrveruca02","mtrich01",1,1,1,1);
      this.char1.avatar.nextFrame();
      this.char2.createNPC(0,0,0,0,"specific",0,1,13549191,10701575,"casual","mthfemwar","wkveruca02",1,"wkveruca02","wkveruca02","wkveruca02",1,1,1,1);
      this.char2.avatar.nextFrame();
      this.char3.createNPC(0,0,0,0,"specific",0,1,16703704,16113531,"open","steamSully",1,1,"wkolfemale","wkolfemale",1,1,1,1,1);
      this.char3.avatar.nextFrame();
      this.char4.createNPC(0,0,0,0,"specific",1,1,16703704,16106581,"open","wkolmale",1,1,"wkolmale","wkolmale",1,1,1,1,1);
      this.char4.avatar.nextFrame();
      this.char4._xscale = this.char4._yscale = this.char4.charScale = this.char3.charScale = this.char3._xscale = this.char3._yscale = 50;
      this.char4._visible = this.char3._visible = false;
      this.char3.Static = this.char4.Static = true;
      _root.nextFrame();
   }
}
