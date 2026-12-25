class CostumeStore extends NightWatchScene
{
   function CostumeStore(container, base) /*: 4 3 2 */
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
      var _loc3_ = super.__get__sceneContainer().panBoundingBox;
      super.__set__baseGround(500);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Costume Store");
      super.__set__roomNo(778);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._npc1 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 13806194, 4536617, "mannequin", 18, 1, 1, "nw_carnivalhat", "nw_carnivalsuit", 9, 1, "cane02", 1, 1), [0, 0, 0, 0]);
      this._npc2 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(1, 16703704, 15764268, "mannequin", 15, 1, "pbiker1", "p_countvampire", "mtcookslowshirt", "nw_pants", 1, 1, "nw_jacket", 1), [0, 0, 0, 0]);
      this._npc3 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char3, new entity.character.NpcLook("undefined", 16703704, 7489066, "mannequin", "teethGrin2", 1, "SS", "SRrich02", "SRrich", "ss", 1, "dollars", 1, 1), [0, 0, 0, 0]);
      this._npc4 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char4, new entity.character.NpcLook("undefined", 11390076, 3957004, "mannequin", "TT_elf3", "TT_elf2", 1, "TT_elf3", "TT_elf1", "TT_elf1", "TT_elft1", "TT_elfSpear", "TT_elf1", "TT_elf1"), [0, 0, 0, 0]);
      this._npc5 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char5, new entity.character.NpcLook(1, 16506827, 0, "mannequin", 66, 1, "nw_costume1", 1, "nw_costume1", "nw_costume1", "nw_costume1", 1, "nw_costume1", "nw_costume1"), [0, 0, 0, 0]);
      this._npc6 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char6, new entity.character.NpcLook(1, 16703704, 0, "mannequin", "nw_costume2", "nw_costume2", "nw_costume2", "nw_costume2", "nw_costume2", "nw_costume2", 1, 1, "nw_costume2", 1), [0, 0, 0, 0]);
      this._npc7 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char7, new entity.character.NpcLook(1, 16506827, "0xundefined", "mannequin", 96, "nw_costume3", "nw_costume3", 1, "nw_costume3", "nw_costume3", "nw_costume3", 1, 1, "nw_costume3"), [0, 0, 0, 0]);
      this._npc8 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char8, new entity.character.NpcLook(1, 9531729, 0, "mannequin", 64, 1, "nw_costume4", "bald", "nw_costume4", "nw_costume4", "nw_costume4", 1, 1, 1), [0, 0, 0, 0]);
      this._npc9 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char9, new entity.character.NpcLook("undefined", 16703704, 7489066, "mannequin", "mtTwain", "GSgiftShop", "mtCleveland", 1, 1, 10, 1, 1, "GSgiftShop", 1), [0, 0, 0, 0]);
      this._npc10 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char10, new entity.character.NpcLook(1, 16639670, 0, "mannequin", 364, 1, 1, "mthfandancer", "mthywoman", "mthywoman", "mthywoman", 1, "mthywoman", 1), [0, 0, 0, 0]);
      this._npc11 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char11, new entity.character.NpcLook(1, 13274191, 5586989, "mannequin", 19, 1, "policeman", 27, "policeman", "policeman", 1, 1, 1, "policeman"), [0, 0, 0, 0]);
      this._npc12 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char12, new entity.character.NpcLook(1, 16441545, 4536617, "mannequin", 6, 1, "nw_burg", 1, "nw_burg", "nw_burg", 1, "nw_moneysack", 1, 1), [0, 0, 0, 0]);
      this._npc13 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char13, new entity.character.NpcLook(1, 16441545, 4536617, "casual", 6, 1, "nw_burg", 1, "nw_burg", "nw_burg", 1, "nw_moneysack", 1, 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      this._npc1.__get__clip().avatar._y = this._npc1.__get__clip().avatarStartY -= 66;
      this._npc2.__get__clip().avatar._y = this._npc2.__get__clip().avatarStartY -= 66;
      this._npc3.__get__clip().avatar._y = this._npc3.__get__clip().avatarStartY -= 259;
      this._npc4.__get__clip().avatar._y = this._npc4.__get__clip().avatarStartY -= 259;
      this._npc5.__get__clip().avatar._y = this._npc5.__get__clip().avatarStartY -= 62;
      this._npc6.__get__clip().avatar._y = this._npc6.__get__clip().avatarStartY -= 62;
      this._npc7.__get__clip().avatar._y = this._npc7.__get__clip().avatarStartY -= 62;
      this._npc8.__get__clip().avatar._y = this._npc8.__get__clip().avatarStartY -= 62;
      this._npc9.__get__clip().avatar._y = this._npc9.__get__clip().avatarStartY -= 259;
      this._npc10.__get__clip().avatar._y = this._npc10.__get__clip().avatarStartY -= 259;
      this._npc11.__get__clip().avatar._y = this._npc11.__get__clip().avatarStartY -= 62;
      this._npc12.__get__clip().avatar._y = this._npc12.__get__clip().avatarStartY -= 62;
      this._npc2.__get__clip()._xscale = -100;
      this._npc3.__get__clip()._xscale = -100;
      this._npc4.__get__clip()._xscale = -100;
      this._npc5.__get__clip()._xscale = -100;
      this._npc6.__get__clip()._xscale = -100;
      this._npc7.__get__clip()._xscale = -100;
      this._npc8.__get__clip()._xscale = -100;
      this._npc9.__get__clip()._xscale = -100;
      this._npc10.__get__clip()._xscale = -100;
      this._npc11.__get__clip()._xscale = -100;
      this._npc12.__get__clip()._xscale = -100;
      this._npc13.__get__clip()._xscale = -100;
      this._npc13.__get__clip()._visible = false;
      delete this._npc13.__get__clip().onPress;
      delete this._npc13.__get__clip().onRollOver;
      super.__get__base().nextFrame();
   }
   function init()
   {
      for(var _loc3_ = 1; _loc3_ < 13; _loc3_++)
      {
         super.__get__sceneContainer()["char" + _loc3_].onPress = super.__get__sceneContainer()["char" + _loc3_].accessCharOutfit;
      }
      if(super.__get__sceneContainer().sharedContent.alertStage == 6 && !super.__get__avatar().checkEvent("nightwatch_catburglarRan"))
      {
         super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.update);
         this._npc12.__get__clip()._visible = false;
         this._npc13.__get__clip()._visible = true;
         this._npc13.__get__clip().avatar.head.eyes.gotoAndStop("closed");
      }
      if(super.__get__avatar().checkEvent("nightwatch_catburglarRan"))
      {
         this._npc12.__get__clip()._visible = false;
         super.__get__sceneContainer().beads.gotoAndStop(2);
      }
   }
   function update()
   {
      if(this._player.__get__clip()._x < 400 && this._player.__get__clip()._x > 315 && this._player.__get__clip().vSpeed == 0)
      {
         delete super.__get__sceneContainer().onEnterFrame;
         this._player.__get__clip().mouseFollow = false;
         this._player.__get__clip().airControl = false;
         _root.takeClick._visible = true;
         if(this._player.__get__clip()._xscale < 0)
         {
            this._player.__get__clip()._xscale = -this._player.__get__clip()._xscale;
         }
         super.__get__timer().setTimer(0.5, Delegate.create(this, this.burglarEyes));
      }
   }
   function checkHit()
   {
      if(this._npc13.__get__clip()._x >= this._player.__get__clip()._x)
      {
         delete super.__get__sceneContainer().onEnterFrame;
         this._player.cancelPath();
         this._player.__get__clip().action("dizzy");
      }
   }
   function sayWhat()
   {
      _root.manualSay(this._player.__get__clip(), "What was that?");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.playerStartled);
   }
   function sayNothing()
   {
      _root.manualSay(this._player.__get__clip(), "It was just the beads.");
      super.__get__timer().setTimer(0.5, Delegate.create(this, this.burglarJump));
   }
   function playerStartled()
   {
      delete this._player.__get__clip().sayFunction;
      this._player.moveToPoint(new flash.geom.Point(1500, 500));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.playerLaugh));
   }
   function playerLaugh()
   {
      this._player.__get__clip().action("laugh");
      super.__get__timer().setTimer(1, Delegate.create(this, this.sayNothing));
   }
   function burglarEyes()
   {
      this._npc13.__get__clip().avatar.head.eyes.gotoAndStop("open");
      super.__get__timer().setTimer(0.5, Delegate.create(this, this.burglarJump));
   }
   function burglarJump()
   {
      var _loc3_ = new Array();
      _loc3_.push(new flash.geom.Point(135, 408));
      _loc3_.push(new flash.geom.Point(1000, 500));
      this._player.__get__clip().action("grief");
      this._npc13.__get__clip().canRun = true;
      this._npc13.__get__clip().maxSpeed = this._npc13.__get__clip().runMaxSpeed;
      this._npc13.__get__clip().checkHits = true;
      this._npc13.followPath(_loc3_);
      super.__get__sceneContainer().hitPlat._x = -500;
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.checkHit);
      super.__get__eventManager().add(this._npc13, "npc", "ReachedFinalPoint", Delegate.create(this, this.burglarDone));
   }
   function burglarDone()
   {
      super.__get__avatar().completeEvent("nightwatch_alert6_sp");
      super.__get__avatar().completeEvent("nightwatch_catburglarRan");
      _root.takeClick._visible = false;
      this._npc13.__get__clip()._visible = false;
      super.__get__sceneContainer().hitPlat._x = 195.3;
      super.__get__sceneContainer().sharedContent.incomingCallEvent("securityGuard", "aboutQuickCharger");
   }
}
