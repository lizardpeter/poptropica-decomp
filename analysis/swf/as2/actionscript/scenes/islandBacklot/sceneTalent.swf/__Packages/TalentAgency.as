class TalentAgency extends BacklotScene
{
   var _dakota;
   var _gracie;
   var _madison;
   var _mom1;
   var _mom2;
   var _player;
   var _itemNum = 744;
   var _moveNum = 0;
   function TalentAgency(container, base)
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
      _loc3_._visible = false;
      super.baseGround = super.sceneContainer.char._y;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Talent";
      super.roomNo = 787;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.deskVector,super.sceneContainer.deskBitmap,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._mom1 = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(0,7686703,10066329,"casual",236,1,8,1,"distressedmom","distressedmom",1,1,1,1),[0,0,0,0]);
      this._madison = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(0,7686703,0,"casual",14,1,1,21,25,"aztecking",1,1,1,1),[0,0,0,0]);
      this._mom2 = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook(0,16441545,15764268,"casual",243,1,1,32,"bl_mom02","bl_mom02",1,1,1,1),[0,0,0,0]);
      this._dakota = super.characterManager.addNpc(super.sceneContainer.char4,new entity.character.NpcLook(0,16441545,15764268,"casual",313,1,1,43,23,"astroalien2",1,1,1,1),[0,0,0,0]);
      this._gracie = super.characterManager.addNpc(super.sceneContainer.char5,new entity.character.NpcLook(0,13806194,16442803,"casual",9,"mthbonsaiwoman","bl_gracie","bl_gracie","bl_gracie","bl_gracie",1,1,1,1),[0,0,0,0]);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      this._mom1.clip.interaction = "none";
      this._mom1.clip._xscale = -100;
      this._mom1.clip.targetFunction = Delegate.create(this,this.fnMom1Talk);
      this._mom1.clip.isMasked = true;
      delete this._madison.clip.onPress;
      this._madison.clip.onRollover = null;
      delete this._madison.clip.onRollover;
      this._madison.clip._xscale = -100;
      this._madison.clip.sayFunction = Delegate.create(this,this.fnMadisonDone);
      this._madison.clip.isMasked = true;
      this._mom2.clip.interaction = "none";
      this._mom2.clip._xscale = -100;
      this._mom2.clip.targetFunction = Delegate.create(this,this.fnMom2Talk);
      this._mom2.clip.isMasked = true;
      delete this._dakota.clip.onPress;
      this._dakota.clip.onRollover = null;
      delete this._dakota.clip.onRollover;
      this._dakota.clip._xscale = -100;
      this._dakota.clip.sayFunction = Delegate.create(this,this.fnDakotaDone);
      this._dakota.clip.isMasked = true;
      this._gracie.clip.isMasked = true;
      if(super.avatar.checkEvent("backlot_enteredBacklot"))
      {
         this._gracie.clip.interaction = "phrase";
         this._gracie.clip.talkyText = "I told you, it\'s a thousand bucks for\nme to represent you. Unless there\'s\nsomething else I can do for you?";
      }
      else
      {
         this._gracie.clip.interaction = "none";
         this._gracie.clip.targetFunction = Delegate.create(this,this.fnGracieTalk);
      }
      super.sceneContainer.deskBitmap.isMasked = true;
      super.base.nextFrame();
   }
   function init()
   {
      if(super.avatar.checkEvent("backlot_usedHeadshot"))
      {
         this._gracie.clip._visible = false;
      }
   }
   function fnMom1Talk()
   {
      super.base.hideSay(this._mom1.clip);
      super.base.hideSay(this._madison.clip);
      super.base.manualSay(this._mom1.clip,"We knew Madison would be a star\nfrom the moment she was born.\nJust look at those cheekbones!");
      this._mom1.clip.sayFunction = Delegate.create(this,this.fnMom1Done);
   }
   function fnMom1Done()
   {
      delete this._mom1.clip.sayFunction;
      this._madison.clip.interaction = "";
      super.base.manualSay(this._madison.clip,"Mama, I wanna go home.");
      this._madison.clip.interaction = "none";
   }
   function fnMadisonDone()
   {
      super.base.manualSay(this._mom1.clip,"We can\'t go home, sweetie. We sold\nthe house to pay for our bus\nfare to Hollywood, remember?");
   }
   function fnMom2Talk()
   {
      super.base.hideSay(this._mom2.clip);
      super.base.hideSay(this._dakota.clip);
      super.base.manualSay(this._mom2.clip,"My Dakota is so talented.\nLook, she can cry on cue!");
      this._mom2.clip.sayFunction = Delegate.create(this,this.fnMom2Done);
   }
   function fnMom2Done()
   {
      delete this._mom2.clip.sayFunction;
      this._dakota.clip.interaction = "";
      super.base.manualSay(this._dakota.clip,"WAAAA!");
      this._dakota.clip.action("cry");
      this._dakota.clip.interaction = "none";
   }
   function fnDakotaDone()
   {
      super.base.manualSay(this._mom2.clip,"See? She\'s a natural!");
   }
   function fnGracieTalk()
   {
      super.blockInput = true;
      super.base.hideSay(this._gracie.clip);
      super.base.manualSay(this._gracie.clip,"You... you\'re a natural!\nYou\'ve got the look of a star!");
      this._gracie.clip.sayFunction = Delegate.create(this,this.fnGracieDone);
   }
   function fnGracieDone()
   {
      delete this._gracie.clip.sayFunction;
      super.base.manualSay(this._player.clip,"Me? A star?");
      this._player.clip.sayFunction = Delegate.create(this,this.fnPlayerDone);
   }
   function fnPlayerDone()
   {
      delete this._player.clip.sayFunction;
      super.base.manualSay(this._gracie.clip,"Just pay me a thousand\ndollars for your set-up fee\nand we\'ll get started.");
      this._gracie.clip.sayFunction = Delegate.create(this,this.fnGracieDoneMore);
   }
   function fnGracieDoneMore()
   {
      delete this._gracie.clip.sayFunction;
      super.base.manualSay(this._player.clip,"I don\'t have a\nthousand dollars!");
      this._player.clip.sayFunction = Delegate.create(this,this.fnPlayerDoneMore);
   }
   function fnPlayerDoneMore()
   {
      delete this._player.clip.sayFunction;
      super.base.manualSay(this._gracie.clip,"Hmm. If it\'s money you need, I\nheard Harvey Scoops is looking\nfor help with his gossip rag.");
      this._gracie.clip.sayFunction = Delegate.create(this,this.fnGracieDoneMore2);
   }
   function fnGracieDoneMore2()
   {
      delete this._gracie.clip.sayFunction;
      super.avatar.completeEvent("backlot_talkToHarvey");
      super.blockInput = false;
   }
   function fnUseHeadshot()
   {
      if(Math.abs(this._player.clip._x - this._gracie.clip._x) < 350)
      {
         super.blockInput = true;
         this._gracie.clip.interaction = "none";
         this._gracie.clip.onPress();
         this._gracie.clip.targetFunction = Delegate.create(this,this.fnNearGracie);
      }
      else
      {
         super.base.manualSay(this._player.clip,"There\'s nothing to do\nwith it right now.");
      }
   }
   function fnNearGracie()
   {
      super.base.pickedItem = this._itemNum;
      super.base.giveTarget = this._gracie.clip;
      super.popup("givecard.swf",false,false,true);
      this._gracie.clip.giveFunction = Delegate.create(this,this.fnGotCard);
   }
   function fnGotCard()
   {
      this._player.clip.targetHor = false;
      this._player.clip.targetX = this._player.clip._x;
      this._player.clip.targetVer = false;
      this._player.clip.targetY = this._player.clip._y;
      this._player.clip.vSpeed = 0;
      this._player.clip.speed = 0;
      this._player.clip.spin = 0;
      this._player.clip.jumping = false;
      this._player.clip.accel = 0;
      this._player.clip.action("stand");
      if(this._player.clip._xscale > 0)
      {
         this._player.clip._xscale = - this._player.clip._xscale;
      }
      super.base.closePopup();
      super.base.manualSay(this._player.clip,"Can you help me find\nan actress like this?");
      this._player.clip.sayFunction = Delegate.create(this,this.fnGracieSpeak);
   }
   function fnGracieSpeak()
   {
      delete this._player.clip.sayFunction;
      super.base.manualSay(this._gracie.clip,"Oh my... there hasn\'t been an\nactress like this for decades.\nShe was a big star!");
      this._gracie.clip.sayFunction = Delegate.create(this,this.fnPlayerSpeak);
   }
   function fnPlayerSpeak()
   {
      delete this._gracie.clip.sayFunction;
      super.base.manualSay(this._player.clip,"Where could we find\nsomeone like her?");
      this._player.clip.sayFunction = Delegate.create(this,this.fnGracieSpeak2);
   }
   function fnGracieSpeak2()
   {
      delete this._player.clip.sayFunction;
      super.base.manualSay(this._gracie.clip,"I\'ll get you the\nnext best thing...");
      this._gracie.clip.sayFunction = Delegate.create(this,this.fnJump);
   }
   function fnJump()
   {
      delete this._gracie.clip.sayFunction;
      this._gracie.clip.avatar.loadPart("facial",1);
      this._gracie.clip.baseGround = 427;
      this._gracie.clip.jumpup = true;
      this._gracie.clip.minJump = -10;
      this._gracie.clip.highJump = -10;
      this._gracie.clip.fastSpin = 0;
      this._gracie.clip.slowSpin = 0;
      this._gracie.clip.accel = 0;
      this._gracie.clip.jump();
      this._gracie.moveToPoint(new flash.geom.Point(690,427));
      this._gracie.addEventListener("ReachedPoint",Delegate.create(this,this.fnDoneMove));
   }
   function fnDoneMove()
   {
      this._moveNum++;
      if(this._moveNum == 1)
      {
         if(this._player.clip._xscale < 0)
         {
            this._player.clip._xscale = - this._player.clip._xscale;
         }
         this._gracie.clip._xscale = -100;
         super.base.manualSay(this._gracie.clip,"Lacey Williams, at your service! This\ntalent agency thing was just a safety\nnet. I\'ll see you at the studio!");
         this._gracie.clip.sayFunction = Delegate.create(this,this.fnWalkOff);
      }
      else
      {
         super.blockInput = false;
         this._gracie.clip._visible = false;
         super.avatar.completeEvent("backlot_usedHeadshot");
         super.avatar.deleteItem(this._itemNum);
      }
   }
   function fnWalkOff()
   {
      this._gracie.moveToPoint(new flash.geom.Point(this._gracie.clip._x - 600,this._gracie.clip._y));
      this._gracie.addEventListener("ReachedPoint",Delegate.create(this,this.fnDoneMove));
   }
}
