class GhostPromo extends LegacyScene
{
   var _totalFound = 0;
   var _smoke = null;
   var _campaign = "GhostPromo";
   function GhostPromo(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function destroy()
   {
      this._eventManager.destroy();
      this._eventManager = null;
      this._characterManager.destroy();
      this._characterManager = null;
      super.destroy();
   }
   function create()
   {
      super.__get__navBar().btnSave._visible = false;
      super.create();
      this._eventManager = new EventManager();
      super.__get__sceneContainer().exitDoor.onRelease = Delegate.create(this, this.exitToMap);
      super.__get__sceneContainer().exitDoor.onRollOver = super.__get__base().useArrow;
      this._bounding = super.__get__sceneContainer().sizeGuide;
      super.__set__baseGround(super.__get__sceneContainer().char._y);
      super.__set__gravity(1.5);
      super.__set__leftLimit(this._bounding._x);
      super.__set__rightLimit(Math.round(this._bounding._width) + this._bounding._x);
      super.__set__upLimit(this._bounding._y);
      super.__set__downLimit(Math.round(this._bounding._height) + this._bounding._y);
      super.__set__roomName("Ghost Promo");
      super.__set__roomNo(0);
      this._ghostScene = new GhostScene(super.__get__base(), super.__get__sceneContainer());
      this._eventManager.add(this._ghostScene, "ghostScene", "Loaded", Delegate.create(this, this.ghostsLoaded));
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      this._dialogs = new Object();
      this._characterManager = new entity.character.CharacterManager(super.__get__sceneContainer(), super.__get__base());
      this._eventManager.add(this._characterManager, "characterManager", "Loaded", Delegate.create(this, this.initChars));
      this._eventManager.add(this._characterManager, "characterManager", "DialogComplete", Delegate.create(this, this.dialogCompleted));
      this._player = this._characterManager.addPlayer(super.__get__sceneContainer().char);
      this._hunter = new GhostHunter(super.__get__sceneContainer().char1);
      this._hunter.__set__look(new entity.character.NpcLook(0, 13806194, 0, "squint", "GpromoDaphne", "scuffMarks", "GpromoDaphne", 1, "GpromoDaphne", "GpromoDaphne", 1, 1, "GpromoDaphne", 1));
      this._characterManager.add(this._hunter);
      this._suitHolder = this._characterManager.create(1220, 476, false, new entity.character.NpcLook(0, 16506827, 0, "mannequin", "rat", 1, "GpromoHunter", 1, "GpromoHunter", "GpromoHunter", "GpromoHunter", "Gpromo_net", 1, 1));
      this._characterManager.load();
   }
   function init2()
   {
      super.__get__sceneContainer().containmentDoor._visible = false;
      if(this._player.__get__clip().avatar.checkItem(3248, "Store"))
      {
         this.setBackground("damaged");
         this._hunter.destroy();
         this._suitHolder.destroy();
      }
      else if(this._totalFound > 0)
      {
         this.setBackground("active");
         this.startMachine();
         super.__get__sceneContainer().containmentDoor._visible = true;
      }
      else
      {
         this.setBackground("repair");
         this._hunter.__get__clip().avatar.gotoAndPlay("hammer");
      }
      this._suitHolder.removeDefaultInteraction();
      if(this._suitHolder.__get__clip() != undefined && this._suitHolder.__get__clip() != null)
      {
         super.__get__sceneContainer().tubeSwtch.onPress = Delegate.create(this, this.suitPressed);
         super.__get__sceneContainer().tubeSwtch.onRollOver = super.__get__base().useArrow;
         this._suitHolder.__get__clip().onPress = Delegate.create(this, this.suitPressed);
         this._suitHolder.__get__clip().onRollOver = super.__get__base().useArrow;
         this._suitHolder.__get__clip().avatar.head.facial.action();
         this._suitHolder.__get__clip().swapDepths(super.__get__sceneContainer().glassTube.getDepth());
         this._suitHolder.__get__clip().setMask(super.__get__sceneContainer().tubeMask);
         this._suitHolder.__get__clip().isMasked = true;
      }
      super.__get__sceneContainer().glassTube.setMask(super.__get__sceneContainer().tubeMask);
      super.__get__sceneContainer().hideDetector = Delegate.create(this, this.hideDetector);
   }
   function suitPressed()
   {
      super.__set__blockInput(true);
      super.__get__sceneContainer().panChar = this._hunter.clip;
      this._hunter.__get__clip().sayFunction = Delegate.create(this, this.panBack);
      super.manualSay(this._hunter.__get__clip(), utils.Utils.addLineBreaks("Don't touch that! It's for professional ghost hunters only!"));
   }
   function panBack()
   {
      super.__set__blockInput(false);
      super.__get__sceneContainer().panChar = this._player.clip;
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
      var _loc4_ = ["Ghost_caughtGhost_Carrot", "Ghost_caughtGhost_West", "Ghost_caughtGhost_Shrink", "Ghost_caughtGhost_Steam", "Ghost_caughtGhost_Trade"];
      for(var _loc5_ in _loc4_)
      {
         if(super.__get__avatar().checkEvent(_loc4_[_loc5_], "Ghost"))
         {
            this._totalFound++;
         }
      }
      if(super.__get__avatar().checkItem(383, "Ghost") || this._totalFound > 0)
      {
         this.loadDetector();
      }
      if(this._player.__get__clip().avatar.checkItem(3248, "Store"))
      {
         return;
      }
      if(this._totalFound > 2 && !super.__get__base().isActiveMember())
      {
         this._hunter.__get__clip().interaction = "phrase";
         this._hunter.__get__clip().talkyText = utils.Utils.addLineBreaks("Only members can finish the ghost hunt!");
         this._hunter.__get__clip().sayFunction = Delegate.create(this, this.nonMemberPromoBlock);
         return;
      }
      switch(this._totalFound)
      {
         case undefined:
         case 0:
            if(super.__get__avatar().checkItem(383, "Ghost"))
            {
               this._hunter.__get__clip().interaction = "phrase";
               this._hunter.__get__clip().talkyText = utils.Utils.addLineBreaks("What are you waiting for? Go find some ghosts!");
            }
            else
            {
               this._hunter.__get__clip().interaction = "chat";
               this._hunter.__get__clip().q1 = "What's all this?";
               this._hunter.__get__clip().a1 = utils.Utils.addLineBreaks("I had five ghosts imprisioned here, but my machine broke! They've escaped and scattered across Poptropica!");
               this._hunter.__get__clip().q2 = "Can you go get them?";
               this._hunter.__get__clip().a2 = utils.Utils.addLineBreaks("No, I need to stay here and repair the containment unit. Only I know how it works.");
               this._hunter.__get__clip().q3 = "Maybe I can help.";
               this._hunter.__get__clip().a3 = utils.Utils.addLineBreaks("Can you capture the ghosts and bring them back here? I'll make it worth your while, I can promise you that.");
               this._hunter.__get__clip().askFunction3 = Delegate.create(this, this.lockScreen);
               this._hunter.__get__clip().chatFunction3 = Delegate.create(this, this.giveItems);
            }
            break;
         case 1:
            this._hunter.__get__clip().interaction = "phrase";
            this._hunter.__get__clip().talkyText = utils.Utils.addLineBreaks("That's a good start. But there are four left to go.");
            break;
         case 2:
            this._hunter.__get__clip().interaction = "phrase";
            this._hunter.__get__clip().talkyText = utils.Utils.addLineBreaks("You are tenacious aren't you. Three more!");
            break;
         case 3:
            this._hunter.__get__clip().interaction = "phrase";
            this._hunter.__get__clip().talkyText = utils.Utils.addLineBreaks("Bring me two more, and you might end up being a world-famous ghost hunter yourself!");
            break;
         case 4:
            this._hunter.__get__clip().interaction = "phrase";
            this._hunter.__get__clip().talkyText = utils.Utils.addLineBreaks("Great work! Only one left to go!");
            break;
         case 5:
            this._ghostScene.contained = true;
            this._ghostScene.finale = true;
            this._eventManager.add(this._ghostScene, "ghostScene", "AllGhostsCaught", Delegate.create(this, this.allGhostsCaught));
            this._ghostScene.add(new entity.character.NpcLook(1, 6184576, 0, "squint", "Gboater", 1, "Gcloaked", "Gboater", "Gcloaked", "Gcloaked", "Gcloaked", 1, 1, 1), [4956214, 7719520, 12904635], 1000, 900);
            this._ghostScene.add(new entity.character.NpcLook(0, 16777215, 4470824, "open", "pPirateGirl1", "bags", 1, "GpromoBrownLady", "GpromoBrownLady", "GpromoBrownLady", 1, 1, 1, 1), [13353025, 15327392, 16118488], 1100, 925);
            this._ghostScene.add(new entity.character.NpcLook(0, 16777215, 10066329, "squint", "GpromoDaphne", "bags", 1, "sponsorAuntOpal", "astroGossip5", "astroGossip5", 1, "sponsorChipwrecked_AlvinPow", 1, "astroGossip5"), [9976496, 11433429, 13810154], 1150, 950);
            this._ghostScene.add(new entity.character.NpcLook(1, 16777215, 0, "squint", 14, "bags", 1, 44, "FLpirate3", "HunterGiveUp", 1, 1, 1, "skullNavigator"), [10014956, 6930174, 14610686], 1180, 900);
            this._ghostScene.add(new entity.character.NpcLook(1, 16777215, 0, "open", 1, 1, 1, "GpromoHeadlessMan", "GpromoHeadless", 3, 1, 1, 1, 1), [14579002, 15629173, 16374994], 1200, 1000);
            this._ghostScene.load();
            this._hunter.__get__clip().interaction = "phrase";
            this._hunter.__get__clip().talkyText = utils.Utils.addLineBreaks("At last! All of the ghosts have returned!");
            this._hunter.__get__clip().sayFunction = Delegate.create(this, this.startFinale);
            this._hunter.updateLook(new entity.character.NpcLook(0, 16506827, 0, "squint", "rat", 1, "GpromoHunter", 1, "GpromoHunter", "GpromoHunter", "GpromoHunter", "Gpromo_net", 1, 1));
            this._suitHolder.destroy();
            _global.setTimeout(Delegate.create(this, this.showHunterFace), 1500);
            break;
      }
   }
   function update()
   {
      if(!this._player.__get__clip().hurting)
      {
         if(this._player.__get__clip().avatar.hit.hitTest(this._hunter.__get__clip().avatar.hit))
         {
            _loc2_ = 1;
            _loc3_ = 20;
            _loc4_ = -20;
            if(this._player.__get__clip()._x > this._hunter.__get__clip()._x)
            {
               _loc2_ = -1;
            }
            this._hunter.__get__clip().avatar.item.action();
            this._player.knockBack(_loc3_ * _loc2_, _loc4_, 10, "Zap");
         }
      }
   }
   function nonMemberPromoBlock()
   {
      super.__get__base().trackCampaign(this._campaign, "HitNonMemberBlock");
      super.popup("Ghost/nonMemberPromoBlock.swf");
   }
   function startSmoke()
   {
      this._smoke = new Smoke(super.__get__sceneContainer(), 1140, 1000, "mistCloud");
   }
   function exitToMap()
   {
      super.popup("travelmap.swf");
      this._ghostScene.hideDetector();
   }
   function lockScreen()
   {
      this._hunter.__get__clip().avatar.gotoAndPlay("stand");
      super.__set__blockInput(true);
   }
   function showHunterFace()
   {
      this._hunter.__get__clip().avatar.head.facial.action();
   }
   function ghostsLoaded()
   {
   }
   function startFinale()
   {
      this._dialogs.playerFinale1 = this._characterManager.say(this._player, "Yep. So, about making this worth my while...");
      super.__set__blockInput(true);
      delete this._hunter.__get__clip().sayFunction;
      this._hunter.removeDefaultInteraction();
   }
   function dialogCompleted(event)
   {
      switch(event.id)
      {
         case this._dialogs.hunterStart:
            super.getItems([383], "Ghost");
            _global.setTimeout(Delegate.create(this, this.giveNet), 3000);
            break;
         case this._dialogs.hunterStart2:
            super.getItems([370], "Ghost");
            _global.setTimeout(Delegate.create(this, this.giveDetector), 3000);
            break;
         case this._dialogs.hunterStart3:
            _global.setTimeout(Delegate.create(this, this.sendOff), 1000);
            this._hunter.__get__clip().interaction = "phrase";
            this._hunter.__get__clip().talkyText = utils.Utils.addLineBreaks("What are you waiting for? Go find some ghosts!");
            this.showDetector();
            break;
         case this._dialogs.hunterStart4:
            super.__set__blockInput(false);
            break;
         case this._dialogs.playerFinale1:
            this._dialogs.hunterFinale2 = this._characterManager.say(this._hunter, "Oh, you'll get what you've got coming, all right.");
            break;
         case this._dialogs.hunterFinale2:
            this._dialogs.playerFinale2 = this._characterManager.say(this._player, "That sounds needlessly sinister.");
            break;
         case this._dialogs.playerFinale2:
            this._hunter.__get__clip().avatar.head.facial.action();
            this._dialogs.hunterFinale3 = this._characterManager.say(this._hunter, "Awaken, my undead army! Conquer Poptropica – starting with " + super.__get__lso().data.firstName + " " + super.__get__lso().data.lastName + "!");
            break;
         case this._dialogs.hunterFinale3:
            this._dialogs.playerFinale3 = this._characterManager.say(this._player, "Uh oh!");
            break;
         case this._dialogs.playerFinale3:
            this.startHunterShock();
            this.releaseGhosts();
            super.__set__blockInput(false);
            this.loadTimer();
            break;
         case this._dialogs.playerWon:
            super.__get__sceneContainer().placeFunction = Delegate.create(this, this.takeHunterSuit);
            this._player.__get__clip().action("place");
            break;
      }
   }
   function startHunterShock()
   {
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.update);
   }
   function takeHunterSuit()
   {
      this._hunter.updateLook(new entity.character.NpcLook(0, 13806194, 0, "squint", "GpromoDaphne", "scuffMarks", "GpromoDaphne", 1, "GpromoDaphne", "GpromoDaphne", 1, 1, "GpromoDaphne", 1));
      super.getItems([3248], "Store");
      super.__set__blockInput(false);
      _global.setTimeout(Delegate.create(this, this.doWin), 4000);
   }
   function giveNet()
   {
      super.__set__blockInput(true);
      this._dialogs.hunterStart2 = this._characterManager.say(this._hunter, "You'll also need a plasma net equipped to actually capture a ghost.");
   }
   function giveDetector()
   {
      super.__set__blockInput(true);
      this._dialogs.hunterStart3 = this._characterManager.say(this._hunter, "Finally, you can use this EMF Detector to track them down.  It will start flashing if a ghost is in the area.");
   }
   function sendOff()
   {
      this._dialogs.hunterStart4 = this._characterManager.say(this._hunter, "That should be everything you need.  Good hunting!");
   }
   function releaseGhosts()
   {
      this._ghostScene.release();
      fx.FullScreen.fadeColorScreen(false, 0.3, 0.05, 1, super.__get__base().navBar, 16777215, 100);
   }
   function allGhostsCaught()
   {
      delete super.__get__sceneContainer().onEnterFrame;
      this._gameTimer.stopTimer();
      this._timerClip.removeMovieClip();
      super.__set__blockInput(true);
      super.__get__sceneContainer().panChar = this._hunter.clip;
      super.__get__sceneContainer().needle0.spin(true);
      super.__get__sceneContainer().needle1.spin(true);
      super.__get__sceneContainer().needle2.spin(true);
      super.__get__sceneContainer().needle3.spin(true);
      this.shakeDoor(5);
   }
   function explode()
   {
      fx.FullScreen.fadeColorScreen(false, 2, 0.5, 2, super.__get__base().navBar, 12904635, 100);
      super.__get__sceneContainer().containmentDoor._visible = false;
      this.machineDestroyed();
      this._hunter.stun();
      this._player.__get__clip().reachedTargetFunction = Delegate.create(this, this.finale);
      this._player.__get__clip().clickClipTarget(super.__get__sceneContainer().hunterTarget);
      this.startSmoke();
   }
   function shakeDoor(num)
   {
      var _loc5_ = super.__get__sceneContainer().containmentDoor;
      var _loc6_ = 25;
      var _loc4_ = _loc6_ / num;
      var _loc7_ = _loc4_ / 100;
      if(num > 0)
      {
         num -= 1;
         utils.ImageUtils.customBounceTransition(_loc5_, 100 + _loc4_, 0.5 + _loc7_, 100, false, Delegate.create(this, this.shakeDoor, num));
      }
      else
      {
         this.explode();
      }
   }
   function finale()
   {
      super.__get__sceneContainer().panChar = this._player.clip;
      this._player.__get__clip()._xscale = -this._player.__get__clip().charScale;
      this._dialogs.playerWon = this._characterManager.say(this._player, "You won't be scaring anybody else on Poptropica. And just to make sure you stay away from ghosts from now on...");
   }
   function giveItems()
   {
      super.__get__base().trackCampaign(this._campaign, "Start");
      this._dialogs.hunterStart = this._characterManager.say(this._hunter, "Take this log to keep track of the ghosts you've captured.");
   }
   function showDetector()
   {
      super.__get__lso().data.ghostPromo_gotDetector = true;
      super.__get__lso().flush();
      this.loadDetector();
   }
   function loadDetector()
   {
      this._ghostScene.loadDetector(super.__get__base().navBar);
   }
   function startMachine()
   {
      super.__get__sceneContainer().needle0.spin();
      super.__get__sceneContainer().needle1.spin();
      super.__get__sceneContainer().needle2.spin();
      super.__get__sceneContainer().needle3.spin();
      this.setBackground("active");
   }
   function machineDestroyed()
   {
      super.__get__sceneContainer().needle0.stopSpin();
      super.__get__sceneContainer().needle1.stopSpin();
      super.__get__sceneContainer().needle2.stopSpin();
      super.__get__sceneContainer().needle3.stopSpin();
      this.setBackground("damaged");
   }
   function setBackground(frame)
   {
      super.__get__sceneContainer().bgVector.gotoAndStop(frame);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
   }
   function loadTimer()
   {
      this._timerClip = super.__get__navBar().createEmptyMovieClip("timerContainer", super.__get__navBar().getNextHighestDepth());
      this._gameTimer = new GameTimer(this._container, this._timerClip, "time", 1000, 60000, 0, false);
      this._gameTimer.loadTimerAsset("externalAssets/timer.swf", 290, 20, true, 25);
      this._gameTimer.addEventListener("TimesUp", Delegate.create(this, this.doLose));
      this._gameTimer.startTimer();
   }
   function hideDetector()
   {
      this._ghostScene.hideDetector();
   }
   function doLose()
   {
      super.__get__base().trackCampaign(this._campaign, "Lose");
      super.popup("Ghost/promoLose.swf");
      this.hideDetector();
   }
   function doWin()
   {
      super.__get__base().trackCampaign(this._campaign, "Win");
      super.popup("Ghost/promoWin.swf");
      this.hideDetector();
   }
}
