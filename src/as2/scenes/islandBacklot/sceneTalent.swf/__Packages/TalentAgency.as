class TalentAgency extends BacklotScene
{
   var _itemNum = 744;
   var _moveNum = 0;
   function TalentAgency(container, base) /*: 4 3 2 */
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
      _loc3_._visible = false;
      super.__set__baseGround(super.__get__sceneContainer().char._y);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Talent");
      super.__set__roomNo(787);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().deskVector, super.__get__sceneContainer().deskBitmap, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._mom1 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(0, 7686703, 10066329, "casual", 236, 1, 8, 1, "distressedmom", "distressedmom", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._madison = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(0, 7686703, 0, "casual", 14, 1, 1, 21, 25, "aztecking", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._mom2 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char3, new entity.character.NpcLook(0, 16441545, 15764268, "casual", 243, 1, 1, 32, "bl_mom02", "bl_mom02", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._dakota = super.__get__characterManager().addNpc(super.__get__sceneContainer().char4, new entity.character.NpcLook(0, 16441545, 15764268, "casual", 313, 1, 1, 43, 23, "astroalien2", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._gracie = super.__get__characterManager().addNpc(super.__get__sceneContainer().char5, new entity.character.NpcLook(0, 13806194, 16442803, "casual", 9, "mthbonsaiwoman", "bl_gracie", "bl_gracie", "bl_gracie", "bl_gracie", 1, 1, 1, 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      this._mom1.__get__clip().interaction = "none";
      this._mom1.__get__clip()._xscale = -100;
      this._mom1.__get__clip().targetFunction = Delegate.create(this, this.fnMom1Talk);
      this._mom1.__get__clip().isMasked = true;
      delete this._madison.__get__clip().onPress;
      this._madison.__get__clip().onRollover = null;
      delete this._madison.__get__clip().onRollover;
      this._madison.__get__clip()._xscale = -100;
      this._madison.__get__clip().sayFunction = Delegate.create(this, this.fnMadisonDone);
      this._madison.__get__clip().isMasked = true;
      this._mom2.__get__clip().interaction = "none";
      this._mom2.__get__clip()._xscale = -100;
      this._mom2.__get__clip().targetFunction = Delegate.create(this, this.fnMom2Talk);
      this._mom2.__get__clip().isMasked = true;
      delete this._dakota.__get__clip().onPress;
      this._dakota.__get__clip().onRollover = null;
      delete this._dakota.__get__clip().onRollover;
      this._dakota.__get__clip()._xscale = -100;
      this._dakota.__get__clip().sayFunction = Delegate.create(this, this.fnDakotaDone);
      this._dakota.__get__clip().isMasked = true;
      this._gracie.__get__clip().isMasked = true;
      if(super.__get__avatar().checkEvent("backlot_enteredBacklot"))
      {
         this._gracie.__get__clip().interaction = "phrase";
         this._gracie.__get__clip().talkyText = "I told you, it's a thousand bucks for\nme to represent you. Unless there's\nsomething else I can do for you?";
      }
      else
      {
         this._gracie.__get__clip().interaction = "none";
         this._gracie.__get__clip().targetFunction = Delegate.create(this, this.fnGracieTalk);
      }
      super.__get__sceneContainer().deskBitmap.isMasked = true;
      super.__get__base().nextFrame();
   }
   function init()
   {
      if(super.__get__avatar().checkEvent("backlot_usedHeadshot"))
      {
         this._gracie.__get__clip()._visible = false;
      }
   }
   function fnMom1Talk()
   {
      super.__get__base().hideSay(this._mom1.__get__clip());
      super.__get__base().hideSay(this._madison.__get__clip());
      super.__get__base().manualSay(this._mom1.__get__clip(), "We knew Madison would be a star\nfrom the moment she was born.\nJust look at those cheekbones!");
      this._mom1.__get__clip().sayFunction = Delegate.create(this, this.fnMom1Done);
   }
   function fnMom1Done()
   {
      delete this._mom1.__get__clip().sayFunction;
      this._madison.__get__clip().interaction = "";
      super.__get__base().manualSay(this._madison.__get__clip(), "Mama, I wanna go home.");
      this._madison.__get__clip().interaction = "none";
   }
   function fnMadisonDone()
   {
      super.__get__base().manualSay(this._mom1.__get__clip(), "We can't go home, sweetie. We sold\nthe house to pay for our bus\nfare to Hollywood, remember?");
   }
   function fnMom2Talk()
   {
      super.__get__base().hideSay(this._mom2.__get__clip());
      super.__get__base().hideSay(this._dakota.__get__clip());
      super.__get__base().manualSay(this._mom2.__get__clip(), "My Dakota is so talented.\nLook, she can cry on cue!");
      this._mom2.__get__clip().sayFunction = Delegate.create(this, this.fnMom2Done);
   }
   function fnMom2Done()
   {
      delete this._mom2.__get__clip().sayFunction;
      this._dakota.__get__clip().interaction = "";
      super.__get__base().manualSay(this._dakota.__get__clip(), "WAAAA!");
      this._dakota.__get__clip().action("cry");
      this._dakota.__get__clip().interaction = "none";
   }
   function fnDakotaDone()
   {
      super.__get__base().manualSay(this._mom2.__get__clip(), "See? She's a natural!");
   }
   function fnGracieTalk()
   {
      super.__set__blockInput(true);
      super.__get__base().hideSay(this._gracie.__get__clip());
      super.__get__base().manualSay(this._gracie.__get__clip(), "You... you're a natural!\nYou've got the look of a star!");
      this._gracie.__get__clip().sayFunction = Delegate.create(this, this.fnGracieDone);
   }
   function fnGracieDone()
   {
      delete this._gracie.__get__clip().sayFunction;
      super.__get__base().manualSay(this._player.__get__clip(), "Me? A star?");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.fnPlayerDone);
   }
   function fnPlayerDone()
   {
      delete this._player.__get__clip().sayFunction;
      super.__get__base().manualSay(this._gracie.__get__clip(), "Just pay me a thousand\ndollars for your set-up fee\nand we'll get started.");
      this._gracie.__get__clip().sayFunction = Delegate.create(this, this.fnGracieDoneMore);
   }
   function fnGracieDoneMore()
   {
      delete this._gracie.__get__clip().sayFunction;
      super.__get__base().manualSay(this._player.__get__clip(), "I don't have a\nthousand dollars!");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.fnPlayerDoneMore);
   }
   function fnPlayerDoneMore()
   {
      delete this._player.__get__clip().sayFunction;
      super.__get__base().manualSay(this._gracie.__get__clip(), "Hmm. If it's money you need, I\nheard Harvey Scoops is looking\nfor help with his gossip rag.");
      this._gracie.__get__clip().sayFunction = Delegate.create(this, this.fnGracieDoneMore2);
   }
   function fnGracieDoneMore2()
   {
      delete this._gracie.__get__clip().sayFunction;
      super.__get__avatar().completeEvent("backlot_talkToHarvey");
      super.__set__blockInput(false);
   }
   function fnUseHeadshot()
   {
      if(Math.abs(this._player.__get__clip()._x - this._gracie.__get__clip()._x) < 350)
      {
         super.__set__blockInput(true);
         this._gracie.__get__clip().interaction = "none";
         this._gracie.__get__clip().onPress();
         this._gracie.__get__clip().targetFunction = Delegate.create(this, this.fnNearGracie);
      }
      else
      {
         super.__get__base().manualSay(this._player.__get__clip(), "There's nothing to do\nwith it right now.");
      }
   }
   function fnNearGracie()
   {
      super.__get__base().pickedItem = this._itemNum;
      super.__get__base().giveTarget = this._gracie.clip;
      super.popup("givecard.swf", false, false, true);
      this._gracie.__get__clip().giveFunction = Delegate.create(this, this.fnGotCard);
   }
   function fnGotCard()
   {
      this._player.__get__clip().targetHor = false;
      this._player.__get__clip().targetX = this._player.__get__clip()._x;
      this._player.__get__clip().targetVer = false;
      this._player.__get__clip().targetY = this._player.__get__clip()._y;
      this._player.__get__clip().vSpeed = 0;
      this._player.__get__clip().speed = 0;
      this._player.__get__clip().spin = 0;
      this._player.__get__clip().jumping = false;
      this._player.__get__clip().accel = 0;
      this._player.__get__clip().action("stand");
      if(this._player.__get__clip()._xscale > 0)
      {
         this._player.__get__clip()._xscale = -this._player.__get__clip()._xscale;
      }
      super.__get__base().closePopup();
      super.__get__base().manualSay(this._player.__get__clip(), "Can you help me find\nan actress like this?");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.fnGracieSpeak);
   }
   function fnGracieSpeak()
   {
      delete this._player.__get__clip().sayFunction;
      super.__get__base().manualSay(this._gracie.__get__clip(), "Oh my... there hasn't been an\nactress like this for decades.\nShe was a big star!");
      this._gracie.__get__clip().sayFunction = Delegate.create(this, this.fnPlayerSpeak);
   }
   function fnPlayerSpeak()
   {
      delete this._gracie.__get__clip().sayFunction;
      super.__get__base().manualSay(this._player.__get__clip(), "Where could we find\nsomeone like her?");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.fnGracieSpeak2);
   }
   function fnGracieSpeak2()
   {
      delete this._player.__get__clip().sayFunction;
      super.__get__base().manualSay(this._gracie.__get__clip(), "I'll get you the\nnext best thing...");
      this._gracie.__get__clip().sayFunction = Delegate.create(this, this.fnJump);
   }
   function fnJump()
   {
      delete this._gracie.__get__clip().sayFunction;
      this._gracie.__get__clip().avatar.loadPart("facial", 1);
      this._gracie.__get__clip().baseGround = 427;
      this._gracie.__get__clip().jumpup = true;
      this._gracie.__get__clip().minJump = -10;
      this._gracie.__get__clip().highJump = -10;
      this._gracie.__get__clip().fastSpin = 0;
      this._gracie.__get__clip().slowSpin = 0;
      this._gracie.__get__clip().accel = 0;
      this._gracie.__get__clip().jump();
      this._gracie.moveToPoint(new flash.geom.Point(690, 427));
      this._gracie.addEventListener("ReachedPoint", Delegate.create(this, this.fnDoneMove));
   }
   function fnDoneMove()
   {
      this._moveNum++;
      if(this._moveNum == 1)
      {
         if(this._player.__get__clip()._xscale < 0)
         {
            this._player.__get__clip()._xscale = -this._player.__get__clip()._xscale;
         }
         this._gracie.__get__clip()._xscale = -100;
         super.__get__base().manualSay(this._gracie.__get__clip(), "Lacey Williams, at your service! This\ntalent agency thing was just a safety\nnet. I'll see you at the studio!");
         this._gracie.__get__clip().sayFunction = Delegate.create(this, this.fnWalkOff);
      }
      else
      {
         super.__set__blockInput(false);
         this._gracie.__get__clip()._visible = false;
         super.__get__avatar().completeEvent("backlot_usedHeadshot");
         super.__get__avatar().deleteItem(this._itemNum);
      }
   }
   function fnWalkOff()
   {
      this._gracie.moveToPoint(new flash.geom.Point(this._gracie.__get__clip()._x - 600, this._gracie.__get__clip()._y));
      this._gracie.addEventListener("ReachedPoint", Delegate.create(this, this.fnDoneMove));
   }
}
