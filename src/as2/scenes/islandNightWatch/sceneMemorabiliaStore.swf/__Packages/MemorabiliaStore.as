class MemorabiliaStore extends NightWatchScene
{
   var bonusRewardNum = 3318;
   function MemorabiliaStore(cam, base)
   {
      super(cam, base);
      this.scene = cam.scene;
   }
   function create()
   {
      super.create();
      var _loc3_ = super.__get__sceneContainer().sizeGuide;
      super.__set__baseGround(638);
      super.__set__gravity(1.5);
      super.__set__leftLimit(0);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(0);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("MemorabiliaStore");
      super.__set__roomNo(779);
      this.__get__sceneContainer().sizeGuide._visible = false;
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 13277301, 8150886, 1, 390, "nw_sportsowner", 1, "nw_sportsowner", "nw_sportsowner", 2, 1, 1, "nw_sportsowner", 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function init()
   {
      this.mallExit = this.scene.mallExit;
      this.mallExit.desc = ["MallRight", 1065, 1343];
      this.mallExit.labelText = "EXIT";
      this.mallExit.angle = 360;
      this.statue = this.scene.statue;
      this.vault = this.scene.vault;
      var _loc3_ = this.char.avatar;
      this.boxes = this.scene.boxes;
      this.boxes._visible = false;
      if(_loc3_.checkItem(this.medallionNum))
      {
         this.checkBonus();
      }
      else
      {
         if(this.sharedContent.alertStage >= 1)
         {
            this.boxes._visible = true;
            if(!_loc3_.checkEvent("nightwatch_openedSafe"))
            {
               this.boxes.onRollOver = _root.useArrow;
               this.boxes.onRelease = this.makeClick();
               this.boxes.targetFunction = mx.utils.Delegate.create(this, this.reachedBoxes);
            }
         }
         if(this.sharedContent.alertStage == 1)
         {
            this.statue.init(this.char, true);
            this.statue.moveFunc = mx.utils.Delegate.create(this, this.movedStatue);
         }
         else if(this.sharedContent.alertStage == 7 && _loc3_.checkItem(this.photocopyNum))
         {
            this.vault.setState("broken");
            if(!_loc3_.checkEvent("nightwatch_comingSoon"))
            {
               this.statue.init(this.char, true);
               this.statue.moveFunc = mx.utils.Delegate.create(this, this.waitBrokenSafe);
            }
            else
            {
               this.statue.init(this.char, true, this.statue._x + this.statue._width);
            }
         }
         this.shopOwner._visible = false;
         delete this.shopOwner.onEnterFrame;
      }
   }
   function init2()
   {
      this.mallExit.targetFunction = mx.utils.Delegate.create(this, this.tryExit);
      var _loc3_ = this.scene.memoryClick;
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onRelease = this.makeClick();
      _loc3_.targetFunction = mx.utils.Delegate.create(this, this.doMemoryGame);
   }
   function checkBonus()
   {
      if(this.char.avatar.checkEvent("nightwatch_completedBonusQuest"))
      {
         this.shopOwner.talkyText = "Thanks again, pal.";
      }
      else if(this.char.avatar.checkEvent("nightwatch_startedBonusQuest"))
      {
         this.scene.onBonusQuestLoaded = mx.utils.Delegate.create(this, this.bonusQuestLoaded);
         this.sharedContent.loadBonusQuest();
         this.scene.memoryClick._visible = false;
      }
      else
      {
         this.shopOwner._visible = false;
         delete this.shopOwner.onEnterFrame;
      }
   }
   function bonusQuestLoaded(bonusInterface)
   {
      this.shopOwner.targetSave = this.shopOwner.targetFunction;
      this.shopOwner.targetFunction = mx.utils.Delegate.create(this, this.tryEndDay2);
   }
   function startDay2()
   {
      this.char.avatar.completeEvent("nightwatch_startedBonusQuest");
   }
   function waitBrokenSafe()
   {
      this.sharedContent.incomingCallEvent("securityGuard", "suspectFound");
      this.char.avatar.completeEvent("nightwatch_canGetBlowtorch");
   }
   function tryEndDay2()
   {
      var _loc4_ = this.sharedContent.getBonusInterface();
      var _loc3_ = 9 - _loc4_.getNumCards();
      if(_loc3_ == 0)
      {
         _root.takeClick._visible = true;
         this.shopOwner.sayFunction = mx.utils.Delegate.create(this, this.endDay2);
         _root.manualSay(this.shopOwner, "That's twice tonight you've\nsaved my bacon! I want you\nto have this.");
      }
      else
      {
         _root.manualSay(this.shopOwner, "There are still " + _loc3_ + " cards\nmissing. Come back when\nyou have the rest.");
      }
   }
   function endDay2()
   {
      delete this.shopOwner.sayFunction;
      this.shopOwner.targetFunction = this.shopOwner.targetSave;
      this.sharedContent.getBonusInterface().doHide();
      this.scene.getFunction = mx.utils.Delegate.create(this, this.gotBonusCard);
      this.char.avatar.getItem(this.bonusRewardNum);
      _root.pickedItem = this.bonusRewardNum;
      _root.popup("getcard.swf");
   }
   function gotBonusCard()
   {
      delete this.scene.getFunction;
      this.char.avatar.completeEvent("nightwatch_completedBonusQuest");
      _root.takeClick._visible = false;
      _root.popup("NightWatch/bonusQuestFinish.swf", true, true);
      this.shopOwner.talkyText = "Thanks again, pal.";
   }
   function movedStatue()
   {
      if(this.statue.isOpen == true)
      {
         this.enableSafe();
      }
      else
      {
         this.disableSafe();
      }
   }
   function enableSafe()
   {
      var _loc3_ = this.scene.safeClick;
      _loc3_._visible = true;
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onRelease = this.makeClick();
      _loc3_.targetFunction = mx.utils.Delegate.create(this, this.tryOpenSafe);
   }
   function disableSafe()
   {
      var _loc2_ = this.scene.safeClick;
      _loc2_._visible = false;
      delete _loc2_.onRelease;
      delete _loc2_.onRollOver;
      delete _loc2_.targetFunction;
   }
   function tryOpenSafe()
   {
      this.scene.vaultUnlocked = mx.utils.Delegate.create(this, this.vaultUnlocked);
      _root.popup("NightWatch/vault.swf", true, true, false);
   }
   function vaultUnlocked()
   {
      _root.closePopup();
      _root.takeClick._visible = true;
      this.scene.safeClick.targetFunction = mx.utils.Delegate.create(this, this.interactSafe);
      this.vault.onVaultOpened = mx.utils.Delegate.create(this, this.vaultOpened);
      this.vault.doOpen();
   }
   function vaultOpened()
   {
      _root.takeClick._visible = false;
   }
   function interactSafe()
   {
      if(this.char.avatar.checkItem(this.baseballCardNum))
      {
         if(this.char._x < this.vault._x)
         {
            this.char._xscale = -this.char.charScale;
         }
         else
         {
            this.char._xscale = this.char.charScale;
         }
         this.char.action("throw");
         this.vault.putCard();
         this.char.avatar.deleteItem(this.baseballCardNum);
         this.vault.doClose();
         this.disableSafe();
      }
      else
      {
         this.vault.takeCard();
         this.char.avatar.getItem(this.baseballCardNum);
         this.scene.getFunction = mx.utils.Delegate.create(this, this.gotCard);
         _root.pickedItem = this.baseballCardNum;
         _root.popup("getcard.swf");
      }
   }
   function gotCard()
   {
      if(!this.char.avatar.checkEvent("nightwatch_openedSafe"))
      {
         this.char.avatar.completeEvent("nightwatch_openedSafe");
         this.sharedContent.incomingCallEvent("sportsShopOwner", "openedSafe");
         delete this.scene.getFunction;
      }
      else
      {
      }
   }
   function tryExit()
   {
      if(this.char.avatar.checkItem(this.baseballCardNum))
      {
         this.sharedContent.incomingCallEvent("sportsShopOwner", "leavingWithCard");
      }
      else
      {
         this.char.exitRoom(this.mallExit);
      }
   }
   function doMemoryGame()
   {
      _root.popup("NightWatch/cardMemoryGame.swf", true, true);
   }
   function reachedBoxes()
   {
      _root.manualSay(this.char, "This looks out of\nplace. I should call\nthe store owner.");
      this.char.avatar.completeEvent("nightwatch_alert1_sp");
   }
   function makeClick()
   {
      var _loc2_ = function()
      {
         this._parent.char.clickClipTarget(this);
      };
      return _loc2_;
   }
   function initChars()
   {
      this.char = this.scene.char;
      this.shopOwner = this.scene.char1;
      this.shopOwner.interaction = "phrase";
      _root.nextFrame();
   }
}
