class SecurityOffice extends NightWatchScene
{
   var _manager;
   var _player;
   var alertClip;
   var i;
   var applyingForJob = false;
   function SecurityOffice(container, base)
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
      super.baseGround = 425;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      _loc3_._visible = false;
      super.roomName = "Security Office";
      super.roomNo = 765;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.midVector,super.sceneContainer.mid,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit,false);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      this._manager = super.characterManager.addNpc(super.sceneContainer.char1,new entity.character.NpcLook(1,9531729,4536617,"open",19,1,"nw_manager","sears3","nw_manager","nw_manager",1,1,1,1),[0,0,0,0]);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function init()
   {
      this.alertClip = super.sceneContainer.alertClip;
      this.alertClip._visible = false;
      if(super.avatar.checkEvent("nightwatch_completedTask1"))
      {
         this._manager.destroy();
      }
      else
      {
         this.setManager();
      }
      this.setScreens();
      if(super.avatar.checkEvent("nightwatch_gotJob") && !super.avatar.checkItem(this.phoneNum))
      {
         this.setGadgetStoreAlert();
      }
      else
      {
         this.setScreenRotation();
      }
      this.setClicks();
   }
   function init2()
   {
      if(this.applyingForJob)
      {
         _root.takeClick._visible = true;
         this._manager.moveToPoint(new flash.geom.Point(300,super.baseGround));
         this._manager.clip.onPress();
      }
   }
   function setManager()
   {
      this.applyingForJob = true;
      this._manager.clip.interaction = "phrase";
      this._manager.clip.talkyText = "I had to let the last guy go because\nhe was getting spooked, seeing and\nhearing things that weren’t there.";
      this._manager.clip.sayFunction = Delegate.create(this,this.continueManagerChat);
   }
   function continueManagerChat()
   {
      _root.manualSay(this._manager.clip,"Before I can hire you,\nI need to see if you’re up\nfor the job. Follow me.");
      this._manager.clip.sayFunction = Delegate.create(this,this.exitManager);
   }
   function exitManager()
   {
      this._manager.moveToPoint(new flash.geom.Point(super.sceneContainer.mallExit._x,super.baseGround));
      super.timer.setTimer(1,Delegate.create(this,this.exitPlayer));
   }
   function exitPlayer()
   {
      this._player.clip.runMaxSpeed = 6;
      super.sceneContainer.mallExit.onRelease();
   }
   function setScreens()
   {
      this.i = 1;
      var _loc3_;
      while(this.i <= 10)
      {
         _loc3_ = super.sceneContainer["screen" + this.i];
         _loc3_.gotoAndStop(this.i);
         this.i = this.i + 1;
      }
   }
   function setScreenRotation()
   {
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.rotateScreens);
   }
   function rotateScreens()
   {
      this.i = 1;
      var _loc3_;
      while(this.i <= 10)
      {
         if(Math.random() * 120 < 1)
         {
            _loc3_ = super.sceneContainer["screen" + this.i];
            _loc3_.gotoAndStop(Math.ceil(Math.random() * _loc3_._totalframes));
         }
         this.i = this.i + 1;
      }
   }
   function setGadgetStoreAlert()
   {
      super.avatar.completeEvent("nightwatch_alert0");
      this.alertClip._visible = true;
      this.alertClip.onRollOver = _root.useArrow;
      this.alertClip.onRelease = Delegate.create(this,this.giveAlertClue);
      this.alertClip.play();
   }
   function giveAlertClue()
   {
      _root.manualSay(this._player.clip,"I should go check it out.\nThat map on the wall might\nhelp me locate MacGuffin\'s.");
   }
   function setClicks()
   {
      super.sceneContainer.drinks.onRollOver = _root.useArrow;
      super.sceneContainer.drinks.onRelease = Delegate.create(this,this.commentOnDrinks);
      super.sceneContainer.notes.onRollOver = _root.useArrow;
      super.sceneContainer.notes.onRelease = Delegate.create(this,this.commentOnNotes);
      super.sceneContainer.blueprint.onRollOver = _root.useArrow;
      super.sceneContainer.blueprint.onRelease = Delegate.create(this,this.viewBlueprint);
   }
   function viewBlueprint()
   {
      super.popup("NightWatch/BlueprintPopup.swf",true,true,false);
   }
   function commentOnDrinks()
   {
      _root.manualSay(this._player.clip,"The manager warned me to stay\naway from energy drinks.");
   }
   function commentOnNotes()
   {
      _root.manualSay(this._player.clip,"Just a bunch of paranoid notes\nfrom the last watchman.");
   }
   function setMembershipBlock()
   {
      super.sceneContainer.mallExit.onRelease = Delegate.create(this,this.openNonMemberBlock);
   }
   function openNonMemberBlock()
   {
      super.popup("NightWatch/nonMemberBlock.swf",true);
   }
   function clearNonMemberBlock()
   {
      super.sceneContainer.mallExit.onRelease = Delegate.create(this,this.targetMallExit);
   }
   function targetMallExit()
   {
      this._player.clip.clickClipTarget(super.sceneContainer.mallExit);
   }
}
