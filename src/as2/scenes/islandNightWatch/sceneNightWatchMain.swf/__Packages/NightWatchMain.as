class NightWatchMain extends NightWatchScene
{
   function NightWatchMain(container, base) /*: 4 3 2 */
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
      super.__set__baseGround(1425);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      _loc3_._visible = false;
      super.__set__roomName("Main Street");
      super.__set__roomNo(763);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit(), false, 16777215, 0.87);
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._manager = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 9531729, 4536617, "open", 19, 1, "nw_manager", "sears3", "nw_manager", "nw_manager", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._camper1 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(1, 16639926, 10066329, 1, 14, "zeus", "mttwain", "wkmrveruca01", "counterres2", "egyptarch", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._camper2 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char3, new entity.character.NpcLook(1, 16639926, 16362008, 1, 408, "wwphoto", "nateg", 44, "barpatron2", "astrochance", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._camper3 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char4, new entity.character.NpcLook(1, 13806194, 4536617, 1, 5, 1, "huntergiveup", "wwpospector", "lc_alan", "mtcleveland", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._camper4 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char5, new entity.character.NpcLook(0, 16108912, 65535, 3, "pcowgirl1", 1, 1, "srstubb", "mime", "ss", 1, 1, 1, "mthwoman"), [0, 0, 0, 0]);
      this._camper5 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char6, new entity.character.NpcLook(0, 9531729, 0, "squint", 18, "wwcasinopatron2", 1, "skullchinamerch", "nim1", "girlskirt3", 1, 1, "mtdancer", 1), [0, 0, 0, 0]);
      this._camper6 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char7, new entity.character.NpcLook(0, 13806194, 4536617, "open", 63, 1, "sponsormargo", "sponsorcitygirl", "nw_gshirt01", "jefferson", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._camper7 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char8, new entity.character.NpcLook(0, 16703704, 15162414, 1, 356, "freckles", 1, 43, "musicshirt2", "girlskirt5", 1, "pursemetal", 1, 1), [0, 0, 0, 0]);
      this._camper8 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char9, new entity.character.NpcLook(0, 16703704, 10066329, 1, 424, "priding1", "old", "girlhair2", "townie4", "sponsormargo", 1, "distressedmom", 1, 1), [0, 0, 0, 0]);
      super.__get__characterManager().addNpc(super.__get__sceneContainer().char10, new entity.character.NpcLook(1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, [0, 0, 0, 0]));
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      this._manager.__get__clip().isMasked = true;
      this._camper4.__get__clip().isMasked = true;
      this._camper5.__get__clip().isMasked = true;
      this._camper6.__get__clip().isMasked = true;
      this._camper7.__get__clip().isMasked = true;
      this._camper8.__get__clip().isMasked = true;
      this._camper1.__get__clip()._xscale *= -1;
      this._camper2.__get__clip()._xscale *= -1;
      this._camper3.__get__clip()._xscale *= -1;
      this._camper4.__get__clip()._xscale *= -1;
      this._camper5.__get__clip()._xscale *= -1;
      this._camper6.__get__clip()._xscale *= -1;
      this._camper7.__get__clip()._xscale *= -1;
      this._camper8.__get__clip()._xscale *= -1;
      super.__get__base().nextFrame();
   }
   function init()
   {
      _root.checkNPCFriend(super.__get__sceneContainer().char10);
      this.tentMask = super.__get__sceneContainer().tentMask;
      this.doorMask = super.__get__sceneContainer().doorMask;
      this.mallExit = super.__get__sceneContainer().mallExit;
      this.securityExit = super.__get__sceneContainer().securityExit;
      this.buzzer = super.__get__sceneContainer().buzzer;
      this.card4 = super.__get__sceneContainer().card4;
      this.card4._visible = false;
      this.setBackNPCs();
      this.setCampers();
      this.mallExit.targetFunction = Delegate.create(this, this.doorLockedResponse);
      if(super.__get__avatar().checkEvent("nightwatch_applyingForJob"))
      {
         this.setApplied();
      }
      else if(super.__get__avatar().checkEvent("nightwatch_canApply"))
      {
         this.setCanApply();
      }
      else
      {
         this.setBlocked();
      }
      super.__get__sceneContainer().onBonusQuestLoaded = Delegate.create(this, this.bonusQuestLoaded);
   }
   function bonusQuestLoaded(bonusInterface)
   {
      if(!bonusInterface.hasCard(4))
      {
         this.card4._visible = true;
         this.card4.onRollOver = _root.useArrow;
         this.card4.onRelease = Delegate.create(this, this.clickCard4);
         this.card4.onEnterFrame = Delegate.create(this, this.checkCard4Hit);
      }
   }
   function setBackNPCs()
   {
      delete this._camper5.__get__clip().onEnterFrame;
      delete this._camper6.__get__clip().onEnterFrame;
      delete this._camper7.__get__clip().onEnterFrame;
      delete this._camper8.__get__clip().onEnterFrame;
      this._manager.__get__clip().offsetY = this._manager.__get__clip()._y - super.__get__baseGround();
      this._manager.__get__clip()._y = super.baseGround;
      this._manager.__get__clip().ground = super.baseGround;
      this._manager.__get__clip().avatarStartY = this._manager.__get__clip().avatar._y += this._manager.__get__clip().offsetY;
      this._manager.__get__clip().talkHeight = 100 - this._manager.__get__clip().offsetY;
      this._manager.__get__clip().setMask(this.doorMask);
      this._camper6.__get__clip().action("sit");
      this._camper6.__get__clip().setMask(this.tentMask);
      this._camper6.__get__clip().charState = "stand";
      this._camper8.__get__clip().action("sit");
      this._camper8.__get__clip().charState = "stand";
      this._camper8.__get__clip().avatar._y -= 25;
      this._camper8.__get__clip().avatar.foot1._rotation = -40;
      this._camper8.__get__clip().avatar.foot2._rotation = -30;
      this._camper5.__get__clip().action("sit");
      this._camper5.__get__clip().charState = "stand";
      this._camper5.__get__clip().avatar._y -= 15;
      this._camper5.__get__clip().avatar.foot1._rotation = -40;
      this._camper5.__get__clip().avatar.foot2._rotation = -30;
      this._camper5.__get__clip().avatar.hand1._x = 78;
      this._camper5.__get__clip().avatar.hand1._y = 50;
      this._camper7.__get__clip().action("sit");
      this._camper7.__get__clip().charState = "stand";
      this._camper7.__get__clip().avatar._y -= 15;
      this._camper7.__get__clip().avatar.foot1._rotation = -40;
      this._camper7.__get__clip().avatar.foot2._rotation = -30;
      this._camper7.__get__clip().avatar.hand1._x = 78;
      this._camper7.__get__clip().avatar.hand1._y = 50;
   }
   function setCampers()
   {
      this._camper3.__get__clip().interaction = "phrase";
      this._camper3.__get__clip().talkyText = "I can’t wait to get my hands\non the new MacGuffin gadget!";
      this._camper2.__get__clip().interaction = "phrase";
      this._camper2.__get__clip().talkyText = "I don’t even know what it does,\nbut it’s gonna be so epic!";
      this._camper1.__get__clip().interaction = "phrase";
      this._camper1.__get__clip().talkyText = "Hey, no cutting in line!";
      this._camper4.__get__clip().interaction = "phrase";
      this._camper4.__get__clip().talkyText = "I buy every new thing MacGuffin makes.\nThen I sell it on the Internet!";
      this._camper7.__get__clip().interaction = "phrase";
      this._camper7.__get__clip().talkyText = "This line is nothing. I waited for\nthree weeks when they came out with\nthe voice-activated toilet paper.";
      this._camper6.__get__clip().interaction = "phrase";
      this._camper6.__get__clip().talkyText = "This tent is for MacGuffin\nsuperfans only!";
      this._camper5.__get__clip().interaction = "phrase";
      this._camper5.__get__clip().talkyText = "I got a great spot... but I can never\nget here before these old people!";
      this._camper8.__get__clip().interaction = "phrase";
      this._camper8.__get__clip().talkyText = "Feels like I’ve been waiting\nhere for decades!";
   }
   function doorLockedResponse()
   {
      _root.manualSay(this._player.__get__clip(), "The doors are locked.\nThe mall must be closed\nfor the night.");
   }
   function setBlocked()
   {
      this._manager.__get__clip().interaction = "phrase";
      this._manager.__get__clip().talkyText = "The mall doesn't\nopen until 7:00am!";
      this.securityExit._visible = false;
      this.buzzer.onRollOver = _root.useArrow;
      this.buzzer.onRelease = Delegate.create(this, this.clickBuzzer);
      super.__get__sceneContainer().hatch.onPress = super.__get__sceneContainer().bg.onPress;
      this._manager.__get__clip().sayFunction = Delegate.create(this, this.closeHatch);
   }
   function clickBuzzer()
   {
      _root.takeClick._visible = true;
      _root.showSound("ring", this.buzzer._x, this.buzzer._y, 3);
      super.__get__timer().setTimer(1, Delegate.create(this, this.clickMallExit));
   }
   function clickMallExit()
   {
      _root.takeClick._visible = false;
      super.__get__sceneContainer().hatch.gotoAndPlay("open");
      this._manager.__get__clip().onPress();
   }
   function closeHatch()
   {
      super.__get__sceneContainer().hatch.gotoAndPlay("close");
   }
   function setCanApply()
   {
      this._manager.__get__clip().interaction = "phrase";
      this._manager.__get__clip().talkyText = "Are you here for the\nnight watchman job?";
      this._manager.__get__clip().targetFunction = Delegate.create(this, this.showTakeClick);
      this._manager.__get__clip().sayFunction = Delegate.create(this, this.respondToOffer);
      this.securityExit._visible = false;
      this.buzzer.onRollOver = _root.useArrow;
      this.buzzer.onRelease = Delegate.create(this, this.clickBuzzer);
      super.__get__sceneContainer().hatch.onPress = super.__get__sceneContainer().bg.onPress;
   }
   function showTakeClick()
   {
      _root.takeClick._visible = true;
   }
   function respondToOffer()
   {
      _root.manualSay(this._player.__get__clip(), "Sure, I guess so.");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.allowInside);
   }
   function allowInside()
   {
      super.__get__avatar().completeEvent("nightwatch_applyingForJob");
      _root.manualSay(this._manager.__get__clip(), "Hmm, not much enthusiasm -- but I need to\nfill this position, so come inside.");
      this._manager.__get__clip().sayFunction = Delegate.create(this, this.enterMall);
   }
   function enterMall()
   {
      this._player.__get__clip().exitRoom(this.securityExit);
   }
   function setApplied()
   {
      this._manager.destroy();
   }
   function clickCard4()
   {
      this._player.__get__clip().clickClipTarget(this.card4);
   }
   function checkCard4Hit()
   {
      if(this._player.__get__clip().avatar.hit.hitTest(this.card4))
      {
         delete this.card4.onEnterFrame;
         this.sharedContent.getBonusInterface().collectCard(4, this.card4);
      }
   }
}
