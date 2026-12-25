class ParkingLot extends NightWatchScene
{
   var applyText = "Say, why don’t you speak to the\nMall Manager and apply for the job?";
   function ParkingLot(container, base) /*: 4 3 2 */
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
      super.__set__baseGround(972);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      _loc3_._visible = false;
      super.__set__roomName("Parking Lot");
      super.__set__roomNo(764);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit(), false, 16777215, 0.9);
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this._npc1 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char1, new entity.character.NpcLook(1, 16703704, 10066329, "open", 17, "wwrough", "tyson", "realityteen", "securityguard1", "securityguard1", 1, 1, "securityguard1", "securityguard1"), [0, 0, 0, 0]);
      this._npc2 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char2, new entity.character.NpcLook(1, 16441545, 4536617, "casual", 6, "shadow2", 1, "swaziguy2", "mthannie", "birthday_3", 1, 1, "nw_print", 1), [0, 0, 0, 0]);
      this._npc3 = super.__get__characterManager().addNpc(super.__get__sceneContainer().char3, new entity.character.NpcLook(1, 13277301, 8150886, 1, 390, "nw_sportsowner", 1, "nw_sportsowner", "nw_sportsowner", 2, 1, 1, "nw_sportsowner", 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function init()
   {
      this.car = super.__get__sceneContainer().car;
      this.windowMask = super.__get__sceneContainer().windowMask;
      if(super.__get__avatar().checkEvent("nightwatch_canApply"))
      {
         this.setFinished();
      }
      else
      {
         this.setStart();
      }
      this.setClock();
   }
   function setStart()
   {
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.updateScene);
      this._npc1.__get__clip().interaction = "phrase";
      this._npc1.__get__clip().talkyText = "Ten years on the job and they\nlet me go just like that!\nThe mall’s not safe, I tell ya!";
      this._npc1.__get__clip().targetFunction = Delegate.create(this, this.targetNPC1);
      this._npc1.__get__clip().sayFunction = Delegate.create(this, this.exitNPC1);
      this._npc2.__get__clip().interaction = "phrase";
      this._npc2.__get__clip().talkyText = "Too bad about Gus, the security guard,\nbut I guess the stress of the\njob was too much for him.";
      this._npc2.__get__clip().sayFunction = Delegate.create(this, this.exitNPC2);
      this._npc3.__get__clip().interaction = "phrase";
      this._npc3.__get__clip().talkyText = "I know nothing much ever happens here,\nbut with no night watchman, who’s\ngoing to look after my shop?";
      this._npc3.__get__clip().targetFunction = Delegate.create(this, this.reachNPC3);
      this._npc3.__get__clip().sayFunction = Delegate.create(this, this.tellPlayerToApply);
      this._npc2.__get__clip().charScale = this._npc2.__get__clip()._xscale = this._npc2.__get__clip()._yscale = 90;
      this._npc2.__get__clip()._xscale *= -1;
      this._npc2.__get__clip().isMasked = true;
      this._npc2.__get__clip().setMask(this.windowMask);
      this._npc2.__get__clip().onPress = Delegate.create(this, this.targetCar);
      this.bitmapCar();
   }
   function setFinished()
   {
      this._npc1.__get__clip()._visible = false;
      this._npc2.__get__clip()._visible = false;
      this._npc3.__get__clip()._visible = false;
      this.car._visible = false;
      this.windowMask._visible = false;
   }
   function updateScene()
   {
      if(this._player.__get__clip()._x > this._npc1.__get__clip()._x && !this._npc1.__get__clip().exited)
      {
         this._player.__get__clip().mouseFollow = false;
         this._npc1.__get__clip().onPress();
      }
      else if(this._player.__get__clip()._x > 1800 && !this._npc2.__get__clip().exited)
      {
         this._player.__get__clip().mouseFollow = false;
         this._npc2.__get__clip().onPress();
      }
      if(!this._npc1.__get__clip().exited && !this._npc1.__get__clip().talking && this._npc1.__get__clip().charState != "action")
      {
         this._npc1.__get__clip().action("cry");
      }
   }
   function setClock()
   {
      if(super.__get__avatar().checkEvent("nightwatch_gotJob"))
      {
         super.__get__sceneContainer().timeClip.nextFrame();
      }
   }
   function bitmapCar()
   {
      utils.ImageUtils.convertToBitmap(this.car.carFront, false);
      utils.ImageUtils.convertToBitmap(this.car.carBack, false);
   }
   function targetNPC1()
   {
      this._npc1.__get__clip().exited = true;
   }
   function exitNPC1()
   {
      this._npc1.moveToPoint(new flash.geom.Point(2900, 972));
      delete this._npc1.__get__clip().onRollOver;
      delete this._npc1.__get__clip().onPress;
      this._npc1.__get__clip().exited = true;
   }
   function targetCar()
   {
      this._player.moveToPoint(new flash.geom.Point(1770, 972));
      super.__get__eventManager().add(this._player, "player", "ReachedPoint", Delegate.create(this, this.reachedCar));
   }
   function reachedCar()
   {
      this._player.__get__clip()._xscale = this._player.__get__clip().charScale;
      _root.manualSay(this._npc2.__get__clip(), this._npc2.__get__clip().talkyText);
      this._npc2.__get__clip().exited = true;
   }
   function exitNPC2()
   {
      delete this._npc2.__get__clip().onRollOver;
      delete this._npc2.__get__clip().onPress;
      delete this._npc2.__get__clip().onEnterFrame;
      this.car.velocity = 0;
      this.car.acceleration = 0.3;
      this.car.startY = this.car._y;
      this.car.startX = this.car._x;
      this.car.onEnterFrame = Delegate.create(this, this.moveCar);
      this._npc2.__get__clip().exited = true;
   }
   function moveCar()
   {
      if(this.car.velocity < 10)
      {
         this.car.velocity += this.car.acceleration;
      }
      this.car._x += this.car.velocity;
      this._npc2.__get__clip()._x += this.car.velocity;
      this.windowMask._x += this.car.velocity;
      this.car._y = this.car.startY + 1 * Math.sin((this.car._x - this.car.startX) / 8);
      if(this.car._x > super.__get__rightLimit() + 200)
      {
         delete this.car.onEnterFrame;
         this._npc2.__get__clip()._visible = false;
         this.car._visible = false;
         this.windowMask._visible = false;
      }
   }
   function reachNPC3()
   {
      _root.takeClick._visible = true;
   }
   function tellPlayerToApply()
   {
      _root.manualSay(this._npc3.__get__clip(), this.applyText);
      this._npc3.__get__clip().sayFunction = Delegate.create(this, this.exitNPC3);
   }
   function exitNPC3()
   {
      _root.takeClick._visible = false;
      super.__get__avatar().completeEvent("nightwatch_canApply");
      delete this._npc3.__get__clip().sayFunction;
      delete this._npc3.__get__clip().targetFunction;
      this._npc3.__get__clip().talkyText = this.applyText;
   }
}
