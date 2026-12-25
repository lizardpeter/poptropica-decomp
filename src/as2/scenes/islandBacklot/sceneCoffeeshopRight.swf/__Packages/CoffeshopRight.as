class CoffeshopRight extends BacklotScene
{
   function CoffeshopRight(container, base) /*: 4 3 2 */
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
      super.__set__baseGround(472);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Coffeeshop Right");
      super.__set__roomNo(787);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._npc1 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 13806194, 4536617, "casual", 5, "shadow2", 1, "bl_barm", "bl_barf", "butler", 1, "bl_cream", "bl_barf", 1), [0, 0, 0, 0]);
      this._npc2 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(1, 16506827, 4536617, 1, 2, "rowboatman", 1, "sponsor_kk_bully04", "farmerboy", "butler", 1, 1, "hyde", 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
      super.__get__sceneContainer().getCoffee = Delegate.create(this, this.getCoffee);
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      this._npc1.__get__clip().avatar._y = this._npc1.__get__clip().avatarStartY -= 40;
      this._npc1.__get__clip().talkHeight = 140;
      this._npc1.__get__clip().isMasked = true;
      this._npc1.__get__clip().setMask(super.__get__sceneContainer().mask_mc);
      super.__get__sceneContainer().shopName = "Right";
      if(super.__get__avatar().checkItem(this.kirkCoffeeNum))
      {
         this._npc1.__get__clip().interaction = "phrase";
         this._npc1.__get__clip().talkyText = "What can I get you?";
         this._npc1.__get__clip().sayFunction = Delegate.create(this, this.baristaSay2);
         super.__get__sceneContainer().screen.onRollOver = _root.useArrow;
         super.__get__sceneContainer().screen.onRelease = Delegate.create(this, this.screenOnRelease);
      }
      else
      {
         this._npc1.__get__clip().interaction = "phrase";
         this._npc1.__get__clip().talkyText = "What can I get you? Decaf,\nhalf-caf, mega-caf? Latte,\nespresso, latte-espresso?";
         this._npc1.__get__clip().sayFunction = Delegate.create(this, this.baristaSay1);
      }
      if(!super.__get__avatar().checkEvent("backlot_chattedWilly"))
      {
         this._npc2.__get__clip().interaction = "phrase";
         this._npc2.__get__clip().talkyText = "That's right. It's me,\nWilly Bingleman.";
         this._npc2.__get__clip().sayFunction = Delegate.create(this, this.willySay1);
      }
      else
      {
         this._npc2.__get__clip().interaction = "phrase";
         this._npc2.__get__clip().talkyText = "I can't believe you never\nheard of me... Willy Bingleman.";
         super.__get__avatar().completeEvent("backlot_chattedWilly");
      }
      if(super.__get__avatar().checkEvent("backlot_usedBlackHat"))
      {
         this._npc2.__get__clip()._visible = false;
      }
      super.__get__sceneContainer().soy_btn.onRollOver = _root.useArrow;
      super.__get__sceneContainer().soy_btn.onRelease = Delegate.create(this, this.soyOnRelease);
      super.__get__sceneContainer().milk_btn.onRollOver = _root.useArrow;
      super.__get__sceneContainer().milk_btn.onRelease = Delegate.create(this, this.milkOnRelease);
      super.__get__sceneContainer().coffeemachine.onRollOver = _root.useArrow;
      super.__get__sceneContainer().coffeemachine.onRelease = Delegate.create(this, this.coffeeMachineOnRelease);
   }
   function soyOnRelease()
   {
      if(super.__get__sceneContainer().soy_mc.isplay == true)
      {
         super.__get__sceneContainer().soy_mc.gotoAndPlay("flow");
      }
      else
      {
         super.__get__sceneContainer().soy_mc.gotoAndPlay(2);
      }
   }
   function milkOnRelease()
   {
      if(super.__get__sceneContainer().milk_mc.isplay == true)
      {
         super.__get__sceneContainer().milk_mc.gotoAndPlay("flow");
      }
      else
      {
         super.__get__sceneContainer().milk_mc.gotoAndPlay(2);
      }
   }
   function coffeeMachineOnRelease()
   {
      super.__get__sceneContainer().coffeemachine.gotoAndPlay(2);
   }
   function baristaSay1()
   {
      delete this._npc1.__get__clip().sayFunction;
      _root.manualSay(this._player.__get__clip(), "Nothing for me, thanks.");
   }
   function baristaSay2()
   {
      delete this._npc1.__get__clip().sayFunction;
      _root.takeClick._visible = true;
      _root.manualSay(this._player.__get__clip(), "Half-caf leviathan latte-espresso.");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.baristaSay3);
   }
   function baristaSay3()
   {
      delete this._player.__get__clip().sayFunction;
      _root.manualSay(this._npc1.__get__clip(), "Oh, sorry, we're out of\nlattes. You can order\nsomething else off the menu.");
      this._npc1.__get__clip().sayFunction = Delegate.create(this, this.baristaSay4);
   }
   function baristaSay4()
   {
      delete this._npc1.__get__clip().sayFunction;
      super.popup("Backlot/CoffeePopup.swf", true, true);
      _root.takeClick._visible = false;
      this._npc1.__get__clip().interaction = "phrase";
      this._npc1.__get__clip().talkyText = "What can I get you?";
      this._npc1.__get__clip().sayFunction = Delegate.create(this, this.baristaSay2);
   }
   function willySay1()
   {
      delete this._npc2.__get__clip().sayFunction;
      _root.takeClick._visible = true;
      _root.manualSay(this._player.__get__clip(), "...who?");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.willySay2);
   }
   function willySay2()
   {
      delete this._player.__get__clip().sayFunction;
      _root.manualSay(this._npc2.__get__clip(), "You know... \"Me no likey!\"");
      this._npc2.__get__clip().action("stomp");
      this._npc2.__get__clip().sayFunction = Delegate.create(this, this.willySay3);
   }
   function willySay3()
   {
      delete this._npc2.__get__clip().sayFunction;
      _root.manualSay(this._player.__get__clip(), "I don't follow.");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.willySay4);
   }
   function willySay4()
   {
      delete this._player.__get__clip().sayFunction;
      _root.manualSay(this._npc2.__get__clip(), "You never saw my big hit,\n\"First-Grade Sourpuss?\"");
      this._npc2.__get__clip().sayFunction = Delegate.create(this, this.willySay5);
   }
   function willySay5()
   {
      delete this._npc2.__get__clip().sayFunction;
      _root.manualSay(this._player.__get__clip(), "Sorry, never saw it.");
      this._player.__get__clip().sayFunction = Delegate.create(this, this.willySay6);
   }
   function willySay6()
   {
      delete this._player.__get__clip().sayFunction;
      _root.manualSay(this._npc2.__get__clip(), "Someday I'll get a serious\nrole again, and then\neveryone will likey me!");
      this._npc2.__get__clip().sayFunction = Delegate.create(this, this.willySay7);
   }
   function willySay7()
   {
      delete this._npc2.__get__clip().sayFunction;
      this._npc2.__get__clip().avatar.head.mouth.gotoAndStop("distressedMom");
      _root.takeClick._visible = false;
      this._npc2.__get__clip().interaction = "phrase";
      this._npc2.__get__clip().talkyText = "I can't believe you never\nheard of me... Willy Bingleman.";
      super.__get__avatar().completeEvent("backlot_chattedWilly");
   }
   function screenOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().screen._x, super.__get__sceneContainer().screen._y));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.screenOpen));
   }
   function screenOpen()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      super.popup("Backlot/CoffeePopup.swf", true, true);
   }
   function getCoffee()
   {
      _root.savedClose();
      _root.popupClose.btnClose.onRelease();
      _root.takeClick._visible = false;
      if(!super.__get__avatar().checkItem(this.rightCoffeeNum))
      {
         super.__get__avatar().getItem(this.rightCoffeeNum);
      }
      _root.pickedItem = this.rightCoffeeNum;
      _root.popup("getcard.swf");
   }
   function fnUseBlackHat()
   {
      if(Math.abs(this._player.__get__clip()._x - this._npc2.__get__clip()._x) < 350)
      {
         _root.takeClick._visible = true;
         this._npc2.__get__clip().interaction = "none";
         this._npc2.__get__clip().onPress();
         this._npc2.__get__clip().targetFunction = Delegate.create(this, this.fnNearnpc2);
         return true;
      }
      else
      {
         return false;
      }
   }
   function fnUseWhiteHat()
   {
      if(Math.abs(this._player.__get__clip()._x - this._npc2.__get__clip()._x) < 350)
      {
         super.__get__base().manualSay(this._player.__get__clip(), "I don't think he would\nmake a good hero.");
         return true;
      }
      else
      {
         return false;
      }
   }
   function fnNearnpc2()
   {
      super.__get__base().pickedItem = this.blackHatNum;
      super.__get__base().giveTarget = this._npc2.clip;
      super.popup("givecard.swf", false, false, true);
      this._npc2.__get__clip().giveFunction = Delegate.create(this, this.fnGotHat);
   }
   function fnGotHat()
   {
      super.__get__base().closePopup();
      this._npc2.__get__clip().avatar.loadPart("hair", "bl_villain");
      this._npc2.__get__clip().interaction = "";
      super.__get__base().manualSay(this._npc2.__get__clip(), "At last, a chance to\nshow my dark side!");
      this._npc2.__get__clip().sayFunction = Delegate.create(this, this.fnWalkOff);
   }
   function fnWalkOff()
   {
      this._npc2.moveToPoint(new flash.geom.Point(370, this._npc2.__get__clip()._y));
      this._npc2.addEventListener("ReachedPoint", Delegate.create(this, this.fnDoneWalk));
   }
   function fnDoneWalk()
   {
      _root.takeClick._visible = false;
      this._npc2.__get__clip()._visible = false;
      super.__get__avatar().completeEvent("backlot_usedBlackHat");
      super.__get__avatar().deleteItem(this.blackHatNum);
   }
}
