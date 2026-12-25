class SecurityOffice extends NightWatchScene
{
   var applyingForJob = false;
   function SecurityOffice(container, base) /*: 4 3 2 */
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
      var _loc3_ = super.__get__sceneContainer().sizeGuide;
      super.__set__baseGround(425);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      _loc3_._visible = false;
      super.__set__roomName("Security Office");
      super.__set__roomNo(765);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().midVector, super.__get__sceneContainer().mid, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit(), false);
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._manager = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 9531729, 4536617, "open", 19, 1, "nw_manager", "sears3", "nw_manager", "nw_manager", 1, 1, 1, 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      this.alertClip = super.__get__sceneContainer().alertClip;
      this.alertClip._visible = false;
      if(super.__get__avatar().checkEvent("nightwatch_completedTask1"))
      {
         this._manager.destroy();
      }
      else
      {
         this.setManager();
      }
      this.setScreens();
      if(super.__get__avatar().checkEvent("nightwatch_gotJob") && !super.__get__avatar().checkItem(this.phoneNum))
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
         this._manager.moveToPoint(new flash.geom.Point(300, super.__get__baseGround()));
         this._manager.__get__clip().onPress();
      }
   }
   function setManager()
   {
      this.applyingForJob = true;
      this._manager.__get__clip().interaction = "phrase";
      this._manager.__get__clip().talkyText = "I had to let the last guy go because\nhe was getting spooked, seeing and\nhearing things that weren’t there.";
      this._manager.__get__clip().sayFunction = Delegate.create(this, this.continueManagerChat);
   }
   function continueManagerChat()
   {
      _root.manualSay(this._manager.__get__clip(), "Before I can hire you,\nI need to see if you’re up\nfor the job. Follow me.");
      this._manager.__get__clip().sayFunction = Delegate.create(this, this.exitManager);
   }
   function exitManager()
   {
      this._manager.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().mallExit._x, super.__get__baseGround()));
      super.__get__timer().setTimer(1, Delegate.create(this, this.exitPlayer));
   }
   function exitPlayer()
   {
      this._player.__get__clip().runMaxSpeed = 6;
      super.__get__sceneContainer().mallExit.onRelease();
   }
   function setScreens()
   {
      this.i = 1;
      while(this.i <= 10)
      {
         _loc3_ = super.__get__sceneContainer()["screen" + this.i];
         _loc3_.gotoAndStop(this.i);
         this.i++;
      }
   }
   function setScreenRotation()
   {
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.rotateScreens);
   }
   function rotateScreens()
   {
      this.i = 1;
      while(this.i <= 10)
      {
         if(Math.random() * 120 < 1)
         {
            _loc3_ = super.__get__sceneContainer()["screen" + this.i];
            _loc3_.gotoAndStop(Math.ceil(Math.random() * _loc3_._totalframes));
         }
         this.i++;
      }
   }
   function setGadgetStoreAlert()
   {
      super.__get__avatar().completeEvent("nightwatch_alert0");
      this.alertClip._visible = true;
      this.alertClip.onRollOver = _root.useArrow;
      this.alertClip.onRelease = Delegate.create(this, this.giveAlertClue);
      this.alertClip.play();
   }
   function giveAlertClue()
   {
      _root.manualSay(this._player.__get__clip(), "I should go check it out.\nThat map on the wall might\nhelp me locate MacGuffin's.");
   }
   function setClicks()
   {
      super.__get__sceneContainer().drinks.onRollOver = _root.useArrow;
      super.__get__sceneContainer().drinks.onRelease = Delegate.create(this, this.commentOnDrinks);
      super.__get__sceneContainer().notes.onRollOver = _root.useArrow;
      super.__get__sceneContainer().notes.onRelease = Delegate.create(this, this.commentOnNotes);
      super.__get__sceneContainer().blueprint.onRollOver = _root.useArrow;
      super.__get__sceneContainer().blueprint.onRelease = Delegate.create(this, this.viewBlueprint);
   }
   function viewBlueprint()
   {
      super.popup("NightWatch/BlueprintPopup.swf", true, true, false);
   }
   function commentOnDrinks()
   {
      _root.manualSay(this._player.__get__clip(), "The manager warned me to stay\naway from energy drinks.");
   }
   function commentOnNotes()
   {
      _root.manualSay(this._player.__get__clip(), "Just a bunch of paranoid notes\nfrom the last watchman.");
   }
   function setMembershipBlock()
   {
      super.__get__sceneContainer().mallExit.onRelease = Delegate.create(this, this.openNonMemberBlock);
   }
   function openNonMemberBlock()
   {
      super.popup("NightWatch/nonMemberBlock.swf", true);
   }
   function clearNonMemberBlock()
   {
      super.__get__sceneContainer().mallExit.onRelease = Delegate.create(this, this.targetMallExit);
   }
   function targetMallExit()
   {
      this._player.__get__clip().clickClipTarget(super.__get__sceneContainer().mallExit);
   }
}
