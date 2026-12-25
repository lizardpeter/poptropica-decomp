class CoffeshopLeft extends BacklotScene
{
   function CoffeshopLeft(container, base) /*: 4 3 2 */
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
      super.__set__roomName("Coffeeshop Left");
      super.__set__roomNo(787);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._npc1 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 13806194, 4536617, "casual", 5, 1, 1, "bl_barf", "bl_barf", "bl_barf", 1, "bl_latte", "bl_barf", 1), [0, 0, 0, 0]);
      this._npc2 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(1, 13806194, 16445609, "open", 235, 1, "explorer", "bl_hipm", "bl_hipm", "egyptarch", 1, 1, 1, 1), [0, 0, 0, 0]);
      this._npc3 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char3, new entity.character.NpcLook(1, 16441545, 5785918, "casual", 229, "beardmed4", 1, "bl_hipd", "wlgoon", "edison", 1, "paper", 1, 1), [0, 0, 0, 0]);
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
      this._npc1.__get__clip()._xscale = -100;
      this._npc2.__get__clip()._xscale = -100;
      super.__get__sceneContainer().shopName = "Left";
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
         this._npc1.__get__clip().talkyText = "Interest you in a fair\ntrade organic coffee today?";
         this._npc1.__get__clip().sayFunction = Delegate.create(this, this.baristaSay1);
      }
      this._npc2.__get__clip().interaction = "phrase";
      this._npc2.__get__clip().talkyText = "My big break is coming any day\nnow. I just missed out on a role\nas \"Surprised Onlooker #3!\"";
      this._npc3.__get__clip().interaction = "phrase";
      this._npc3.__get__clip().talkyText = "I'm working on a killer original\nscreenplay, \"The Explodo-Squad.\"\nIt's like \"Bomb-Bots\" meets\n\"The Robo-Bombers\"-\nbut in outer space!";
      super.__get__sceneContainer().stroller.onRollOver = _root.useArrow;
      super.__get__sceneContainer().stroller.onRelease = Delegate.create(this, this.strollerOnRelease);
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
   function strollerOnRelease()
   {
      this._player.moveToPoint(new flash.geom.Point(super.__get__sceneContainer().stroller._x - 35, super.__get__sceneContainer().stroller._y));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.strollerSay));
   }
   function strollerSay()
   {
      super.__get__eventManager().remove(this._player, "player", "ReachedPoint");
      if(this._player.__get__clip()._xscale > 0)
      {
         this._player.__get__clip()._xscale = -this._player.__get__clip()._xscale;
      }
      this._player.__get__clip().avatar.gotoAndPlay("salute");
      _root.showSound("tickle", super.__get__sceneContainer().stroller._x, super.__get__sceneContainer().stroller._y - 100);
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
      _root.manualSay(this._npc1.__get__clip(), "Oh, sorry, we're out of\nespresso. You can order\nsomething else off the menu.");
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
      if(!super.__get__avatar().checkItem(this.leftCoffeeNum))
      {
         super.__get__avatar().getItem(this.leftCoffeeNum);
      }
      _root.pickedItem = this.leftCoffeeNum;
      _root.popup("getcard.swf");
   }
}
