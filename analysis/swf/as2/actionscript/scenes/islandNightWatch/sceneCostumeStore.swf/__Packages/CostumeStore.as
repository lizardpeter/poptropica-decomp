class CostumeStore extends NightWatchScene
{
   var _npc1;
   var _npc2;
   var _npc3;
   var _npc4;
   var _npc5;
   var _npc6;
   var _npc7;
   var _npc8;
   var _npc9;
   var _npc10;
   var _npc11;
   var _npc12;
   var _npc13;
   var _player;
   function CostumeStore(container, base)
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
      super.baseGround = 500;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Costume Store";
      super.roomNo = 778;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._npc1 = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,13806194,4536617,"mannequin",18,1,1,"nw_carnivalhat","nw_carnivalsuit",9,1,"cane02",1,1),[0,0,0,0]);
      this._npc2 = super.characterManager.addNpc(super.sceneContainer.char2,new entity.character.NpcLook(1,16703704,15764268,"mannequin",15,1,"pbiker1","p_countvampire","mtcookslowshirt","nw_pants",1,1,"nw_jacket",1),[0,0,0,0]);
      this._npc3 = super.characterManager.addNpc(super.sceneContainer.char3,new entity.character.NpcLook("undefined",16703704,7489066,"mannequin","teethGrin2",1,"SS","SRrich02","SRrich","ss",1,"dollars",1,1),[0,0,0,0]);
      this._npc4 = super.characterManager.addNpc(super.sceneContainer.char4,new entity.character.NpcLook("undefined",11390076,3957004,"mannequin","TT_elf3","TT_elf2",1,"TT_elf3","TT_elf1","TT_elf1","TT_elft1","TT_elfSpear","TT_elf1","TT_elf1"),[0,0,0,0]);
      this._npc5 = super.characterManager.addNpc(super.sceneContainer.char5,new entity.character.NpcLook(1,16506827,0,"mannequin",66,1,"nw_costume1",1,"nw_costume1","nw_costume1","nw_costume1",1,"nw_costume1","nw_costume1"),[0,0,0,0]);
      this._npc6 = super.characterManager.addNpc(super.sceneContainer.char6,new entity.character.NpcLook(1,16703704,0,"mannequin","nw_costume2","nw_costume2","nw_costume2","nw_costume2","nw_costume2","nw_costume2",1,1,"nw_costume2",1),[0,0,0,0]);
      this._npc7 = super.characterManager.addNpc(super.sceneContainer.char7,new entity.character.NpcLook(1,16506827,"0xundefined","mannequin",96,"nw_costume3","nw_costume3",1,"nw_costume3","nw_costume3","nw_costume3",1,1,"nw_costume3"),[0,0,0,0]);
      this._npc8 = super.characterManager.addNpc(super.sceneContainer.char8,new entity.character.NpcLook(1,9531729,0,"mannequin",64,1,"nw_costume4","bald","nw_costume4","nw_costume4","nw_costume4",1,1,1),[0,0,0,0]);
      this._npc9 = super.characterManager.addNpc(super.sceneContainer.char9,new entity.character.NpcLook("undefined",16703704,7489066,"mannequin","mtTwain","GSgiftShop","mtCleveland",1,1,10,1,1,"GSgiftShop",1),[0,0,0,0]);
      this._npc10 = super.characterManager.addNpc(super.sceneContainer.char10,new entity.character.NpcLook(1,16639670,0,"mannequin",364,1,1,"mthfandancer","mthywoman","mthywoman","mthywoman",1,"mthywoman",1),[0,0,0,0]);
      this._npc11 = super.characterManager.addNpc(super.sceneContainer.char11,new entity.character.NpcLook(1,13274191,5586989,"mannequin",19,1,"policeman",27,"policeman","policeman",1,1,1,"policeman"),[0,0,0,0]);
      this._npc12 = super.characterManager.addNpc(super.sceneContainer.char12,new entity.character.NpcLook(1,16441545,4536617,"mannequin",6,1,"nw_burg",1,"nw_burg","nw_burg",1,"nw_moneysack",1,1),[0,0,0,0]);
      this._npc13 = super.characterManager.addNpc(super.sceneContainer.char13,new entity.character.NpcLook(1,16441545,4536617,"casual",6,1,"nw_burg",1,"nw_burg","nw_burg",1,"nw_moneysack",1,1),[0,0,0,0]);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      this._npc1.clip.avatar._y = this._npc1.clip.avatarStartY -= 66;
      this._npc2.clip.avatar._y = this._npc2.clip.avatarStartY -= 66;
      this._npc3.clip.avatar._y = this._npc3.clip.avatarStartY -= 259;
      this._npc4.clip.avatar._y = this._npc4.clip.avatarStartY -= 259;
      this._npc5.clip.avatar._y = this._npc5.clip.avatarStartY -= 62;
      this._npc6.clip.avatar._y = this._npc6.clip.avatarStartY -= 62;
      this._npc7.clip.avatar._y = this._npc7.clip.avatarStartY -= 62;
      this._npc8.clip.avatar._y = this._npc8.clip.avatarStartY -= 62;
      this._npc9.clip.avatar._y = this._npc9.clip.avatarStartY -= 259;
      this._npc10.clip.avatar._y = this._npc10.clip.avatarStartY -= 259;
      this._npc11.clip.avatar._y = this._npc11.clip.avatarStartY -= 62;
      this._npc12.clip.avatar._y = this._npc12.clip.avatarStartY -= 62;
      this._npc2.clip._xscale = -100;
      this._npc3.clip._xscale = -100;
      this._npc4.clip._xscale = -100;
      this._npc5.clip._xscale = -100;
      this._npc6.clip._xscale = -100;
      this._npc7.clip._xscale = -100;
      this._npc8.clip._xscale = -100;
      this._npc9.clip._xscale = -100;
      this._npc10.clip._xscale = -100;
      this._npc11.clip._xscale = -100;
      this._npc12.clip._xscale = -100;
      this._npc13.clip._xscale = -100;
      this._npc13.clip._visible = false;
      delete this._npc13.clip.onPress;
      delete this._npc13.clip.onRollOver;
      super.base.nextFrame();
   }
   function init()
   {
      var _loc3_ = 1;
      while(_loc3_ < 13)
      {
         super.sceneContainer["char" + _loc3_].onPress = super.sceneContainer["char" + _loc3_].accessCharOutfit;
         _loc3_ = _loc3_ + 1;
      }
      if(super.sceneContainer.sharedContent.alertStage == 6 && !super.avatar.checkEvent("nightwatch_catburglarRan"))
      {
         super.sceneContainer.onEnterFrame = Delegate.create(this,this.update);
         this._npc12.clip._visible = false;
         this._npc13.clip._visible = true;
         this._npc13.clip.avatar.head.eyes.gotoAndStop("closed");
      }
      if(super.avatar.checkEvent("nightwatch_catburglarRan"))
      {
         this._npc12.clip._visible = false;
         super.sceneContainer.beads.gotoAndStop(2);
      }
   }
   function update()
   {
      if(this._player.clip._x < 400 && this._player.clip._x > 315 && this._player.clip.vSpeed == 0)
      {
         delete super.sceneContainer.onEnterFrame;
         this._player.clip.mouseFollow = false;
         this._player.clip.airControl = false;
         _root.takeClick._visible = true;
         if(this._player.clip._xscale < 0)
         {
            this._player.clip._xscale = - this._player.clip._xscale;
         }
         super.timer.setTimer(0.5,Delegate.create(this,this.burglarEyes));
      }
   }
   function checkHit()
   {
      if(this._npc13.clip._x >= this._player.clip._x)
      {
         delete super.sceneContainer.onEnterFrame;
         this._player.cancelPath();
         this._player.clip.action("dizzy");
      }
   }
   function sayWhat()
   {
      _root.manualSay(this._player.clip,"What was that?");
      this._player.clip.sayFunction = Delegate.create(this,this.playerStartled);
   }
   function sayNothing()
   {
      _root.manualSay(this._player.clip,"It was just the beads.");
      super.timer.setTimer(0.5,Delegate.create(this,this.burglarJump));
   }
   function playerStartled()
   {
      delete this._player.clip.sayFunction;
      this._player.moveToPoint(new flash.geom.Point(1500,500));
      super.eventManager.add(this._player,"player","ReachedPoint",Delegate.create(this,this.playerLaugh));
   }
   function playerLaugh()
   {
      this._player.clip.action("laugh");
      super.timer.setTimer(1,Delegate.create(this,this.sayNothing));
   }
   function burglarEyes()
   {
      this._npc13.clip.avatar.head.eyes.gotoAndStop("open");
      super.timer.setTimer(0.5,Delegate.create(this,this.burglarJump));
   }
   function burglarJump()
   {
      var _loc3_ = new Array();
      _loc3_.push(new flash.geom.Point(135,408));
      _loc3_.push(new flash.geom.Point(1000,500));
      this._player.clip.action("grief");
      this._npc13.clip.canRun = true;
      this._npc13.clip.maxSpeed = this._npc13.clip.runMaxSpeed;
      this._npc13.clip.checkHits = true;
      this._npc13.followPath(_loc3_);
      super.sceneContainer.hitPlat._x = -500;
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.checkHit);
      super.eventManager.add(this._npc13,"npc","ReachedFinalPoint",Delegate.create(this,this.burglarDone));
   }
   function burglarDone()
   {
      super.avatar.completeEvent("nightwatch_alert6_sp");
      super.avatar.completeEvent("nightwatch_catburglarRan");
      _root.takeClick._visible = false;
      this._npc13.clip._visible = false;
      super.sceneContainer.hitPlat._x = 195.3;
      super.sceneContainer.sharedContent.incomingCallEvent("securityGuard","aboutQuickCharger");
   }
}
