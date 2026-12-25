class NightWatchMain extends NightWatchScene
{
   var _camper1;
   var _camper2;
   var _camper3;
   var _camper4;
   var _camper5;
   var _camper6;
   var _camper7;
   var _camper8;
   var _manager;
   var _player;
   var buzzer;
   var card4;
   var doorMask;
   var mallExit;
   var securityExit;
   var sharedContent;
   var tentMask;
   function NightWatchMain(container, base)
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
      var _loc3_ = super.sceneContainer.sizeGuide;
      super.baseGround = 1425;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      _loc3_._visible = false;
      super.roomName = "Main Street";
      super.roomNo = 763;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit,false,16777215,0.87);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._manager = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,9531729,4536617,"open",19,1,"nw_manager","sears3","nw_manager","nw_manager",1,1,1,1),[0,0,0,0]);
      this._camper1 = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(1,16639926,10066329,1,14,"zeus","mttwain","wkmrveruca01","counterres2","egyptarch",1,1,1,1),[0,0,0,0]);
      this._camper2 = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(1,16639926,16362008,1,408,"wwphoto","nateg",44,"barpatron2","astrochance",1,1,1,1),[0,0,0,0]);
      this._camper3 = super.characterManager.addNpc(super.sceneContainer.char4,new entity.character.NpcLook(1,13806194,4536617,1,5,1,"huntergiveup","wwpospector","lc_alan","mtcleveland",1,1,1,1),[0,0,0,0]);
      this._camper4 = super.characterManager.addNpc(super.sceneContainer.char5,new entity.character.NpcLook(0,16108912,65535,3,"pcowgirl1",1,1,"srstubb","mime","ss",1,1,1,"mthwoman"),[0,0,0,0]);
      this._camper5 = super.characterManager.addNpc(super.sceneContainer.char6,new entity.character.NpcLook(0,9531729,0,"squint",18,"wwcasinopatron2",1,"skullchinamerch","nim1","girlskirt3",1,1,"mtdancer",1),[0,0,0,0]);
      this._camper6 = super.characterManager.addNpc(super.sceneContainer.char7,new entity.character.NpcLook(0,13806194,4536617,"open",63,1,"sponsormargo","sponsorcitygirl","nw_gshirt01","jefferson",1,1,1,1),[0,0,0,0]);
      this._camper7 = super.characterManager.addNpc(super.sceneContainer.char8,new entity.character.NpcLook(0,16703704,15162414,1,356,"freckles",1,43,"musicshirt2","girlskirt5",1,"pursemetal",1,1),[0,0,0,0]);
      this._camper8 = super.characterManager.addNpc(super.sceneContainer.char9,new entity.character.NpcLook(0,16703704,10066329,1,424,"priding1","old","girlhair2","townie4","sponsormargo",1,"distressedmom",1,1),[0,0,0,0]);
      super.characterManager.addNpc(super.sceneContainer.char10,new entity.character.NpcLook(1,0,0,1,1,1,1,1,1,1,1,1,1,1,[0,0,0,0]));
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      this._manager.clip.isMasked = true;
      this._camper4.clip.isMasked = true;
      this._camper5.clip.isMasked = true;
      this._camper6.clip.isMasked = true;
      this._camper7.clip.isMasked = true;
      this._camper8.clip.isMasked = true;
      this._camper1.clip._xscale *= -1;
      this._camper2.clip._xscale *= -1;
      this._camper3.clip._xscale *= -1;
      this._camper4.clip._xscale *= -1;
      this._camper5.clip._xscale *= -1;
      this._camper6.clip._xscale *= -1;
      this._camper7.clip._xscale *= -1;
      this._camper8.clip._xscale *= -1;
      super.base.nextFrame();
   }
   function init()
   {
      _root.checkNPCFriend(super.sceneContainer.char10);
      this.tentMask = super.sceneContainer.tentMask;
      this.doorMask = super.sceneContainer.doorMask;
      this.mallExit = super.sceneContainer.mallExit;
      this.securityExit = super.sceneContainer.securityExit;
      this.buzzer = super.sceneContainer.buzzer;
      this.card4 = super.sceneContainer.card4;
      this.card4._visible = false;
      this.setBackNPCs();
      this.setCampers();
      this.mallExit.targetFunction = Delegate.create(this,this.doorLockedResponse);
      if(super.avatar.checkEvent("nightwatch_applyingForJob"))
      {
         this.setApplied();
      }
      else if(super.avatar.checkEvent("nightwatch_canApply"))
      {
         this.setCanApply();
      }
      else
      {
         this.setBlocked();
      }
      super.sceneContainer.onBonusQuestLoaded = Delegate.create(this,this.bonusQuestLoaded);
   }
   function bonusQuestLoaded(bonusInterface)
   {
      if(!bonusInterface.hasCard(4))
      {
         this.card4._visible = true;
         this.card4.onRollOver = _root.useArrow;
         this.card4.onRelease = Delegate.create(this,this.clickCard4);
         this.card4.onEnterFrame = Delegate.create(this,this.checkCard4Hit);
      }
   }
   function setBackNPCs()
   {
      delete this._camper5.clip.onEnterFrame;
      delete this._camper6.clip.onEnterFrame;
      delete this._camper7.clip.onEnterFrame;
      delete this._camper8.clip.onEnterFrame;
      this._manager.clip.offsetY = this._manager.clip._y - super.baseGround;
      this._manager.clip._y = super.baseGround;
      this._manager.clip.ground = super.baseGround;
      this._manager.clip.avatarStartY = this._manager.clip.avatar._y += this._manager.clip.offsetY;
      this._manager.clip.talkHeight = 100 - this._manager.clip.offsetY;
      this._manager.clip.setMask(this.doorMask);
      this._camper6.clip.action("sit");
      this._camper6.clip.setMask(this.tentMask);
      this._camper6.clip.charState = "stand";
      this._camper8.clip.action("sit");
      this._camper8.clip.charState = "stand";
      this._camper8.clip.avatar._y -= 25;
      this._camper8.clip.avatar.foot1._rotation = -40;
      this._camper8.clip.avatar.foot2._rotation = -30;
      this._camper5.clip.action("sit");
      this._camper5.clip.charState = "stand";
      this._camper5.clip.avatar._y -= 15;
      this._camper5.clip.avatar.foot1._rotation = -40;
      this._camper5.clip.avatar.foot2._rotation = -30;
      this._camper5.clip.avatar.hand1._x = 78;
      this._camper5.clip.avatar.hand1._y = 50;
      this._camper7.clip.action("sit");
      this._camper7.clip.charState = "stand";
      this._camper7.clip.avatar._y -= 15;
      this._camper7.clip.avatar.foot1._rotation = -40;
      this._camper7.clip.avatar.foot2._rotation = -30;
      this._camper7.clip.avatar.hand1._x = 78;
      this._camper7.clip.avatar.hand1._y = 50;
   }
   function setCampers()
   {
      this._camper3.clip.interaction = "phrase";
      this._camper3.clip.talkyText = "I can’t wait to get my hands\non the new MacGuffin gadget!";
      this._camper2.clip.interaction = "phrase";
      this._camper2.clip.talkyText = "I don’t even know what it does,\nbut it’s gonna be so epic!";
      this._camper1.clip.interaction = "phrase";
      this._camper1.clip.talkyText = "Hey, no cutting in line!";
      this._camper4.clip.interaction = "phrase";
      this._camper4.clip.talkyText = "I buy every new thing MacGuffin makes.\nThen I sell it on the Internet!";
      this._camper7.clip.interaction = "phrase";
      this._camper7.clip.talkyText = "This line is nothing. I waited for\nthree weeks when they came out with\nthe voice-activated toilet paper.";
      this._camper6.clip.interaction = "phrase";
      this._camper6.clip.talkyText = "This tent is for MacGuffin\nsuperfans only!";
      this._camper5.clip.interaction = "phrase";
      this._camper5.clip.talkyText = "I got a great spot... but I can never\nget here before these old people!";
      this._camper8.clip.interaction = "phrase";
      this._camper8.clip.talkyText = "Feels like I’ve been waiting\nhere for decades!";
   }
   function doorLockedResponse()
   {
      _root.manualSay(this._player.clip,"The doors are locked.\nThe mall must be closed\nfor the night.");
   }
   function setBlocked()
   {
      this._manager.clip.interaction = "phrase";
      this._manager.clip.talkyText = "The mall doesn\'t\nopen until 7:00am!";
      this.securityExit._visible = false;
      this.buzzer.onRollOver = _root.useArrow;
      this.buzzer.onRelease = Delegate.create(this,this.clickBuzzer);
      super.sceneContainer.hatch.onPress = super.sceneContainer.bg.onPress;
      this._manager.clip.sayFunction = Delegate.create(this,this.closeHatch);
   }
   function clickBuzzer()
   {
      _root.takeClick._visible = true;
      _root.showSound("ring",this.buzzer._x,this.buzzer._y,3);
      super.timer.setTimer(1,Delegate.create(this,this.clickMallExit));
   }
   function clickMallExit()
   {
      _root.takeClick._visible = false;
      super.sceneContainer.hatch.gotoAndPlay("open");
      this._manager.clip.onPress();
   }
   function closeHatch()
   {
      super.sceneContainer.hatch.gotoAndPlay("close");
   }
   function setCanApply()
   {
      this._manager.clip.interaction = "phrase";
      this._manager.clip.talkyText = "Are you here for the\nnight watchman job?";
      this._manager.clip.targetFunction = Delegate.create(this,this.showTakeClick);
      this._manager.clip.sayFunction = Delegate.create(this,this.respondToOffer);
      this.securityExit._visible = false;
      this.buzzer.onRollOver = _root.useArrow;
      this.buzzer.onRelease = Delegate.create(this,this.clickBuzzer);
      super.sceneContainer.hatch.onPress = super.sceneContainer.bg.onPress;
   }
   function showTakeClick()
   {
      _root.takeClick._visible = true;
   }
   function respondToOffer()
   {
      _root.manualSay(this._player.clip,"Sure, I guess so.");
      this._player.clip.sayFunction = Delegate.create(this,this.allowInside);
   }
   function allowInside()
   {
      super.avatar.completeEvent("nightwatch_applyingForJob");
      _root.manualSay(this._manager.clip,"Hmm, not much enthusiasm -- but I need to\nfill this position, so come inside.");
      this._manager.clip.sayFunction = Delegate.create(this,this.enterMall);
   }
   function enterMall()
   {
      this._player.clip.exitRoom(this.securityExit);
   }
   function setApplied()
   {
      this._manager.destroy();
   }
   function clickCard4()
   {
      this._player.clip.clickClipTarget(this.card4);
   }
   function checkCard4Hit()
   {
      if(this._player.clip.avatar.hit.hitTest(this.card4))
      {
         delete this.card4.onEnterFrame;
         this.sharedContent.getBonusInterface().collectCard(4,this.card4);
      }
   }
}
