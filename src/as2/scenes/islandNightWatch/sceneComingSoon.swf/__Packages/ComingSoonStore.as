class ComingSoonStore extends NightWatchScene
{
   function ComingSoonStore(cam, base)
   {
      super(cam, base);
      this.scene = cam.scene;
   }
   function create()
   {
      super.create();
      var _loc3_ = super.__get__sceneContainer().sizeGuide;
      super.__set__baseGround(544);
      super.__set__gravity(1.5);
      super.__set__leftLimit(0);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(0);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("ComingSoon");
      super.__set__roomNo(781);
      this.__get__sceneContainer().sizeGuide._visible = false;
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      this.__get__characterManager().addNpc(this.__get__sceneContainer().char1, new entity.character.NpcLook(1, 16441545, 4536617, "casual", 6, 1, "nw_burg", 1, "nw_burg", "nw_burg", 1, "nw_moneysack", 1, 1), [0, 0, 0, 0]);
      super.__get__characterManager().load();
   }
   function init()
   {
      var _loc2_ = this.scene.mallExit;
      _loc2_.desc = ["MallRight", 1060, 1940];
      _loc2_.labelText = "EXIT";
      _loc2_.angle = 360;
      this.ventExit = this.scene.ventExit;
      this.ventExit.desc = ["Vent", 43, 1883];
      this.ventExit.labelText = "GO UP";
      this.ventExit.angle = 90;
      var _loc3_ = this.char.avatar;
      if(_loc3_.checkItem(this.medallionNum) == true)
      {
         this.thief._visible = false;
         this.scene.card._visible = false;
      }
      else if(_loc3_.checkEvent("nightwatch_comingSoon"))
      {
         this.thief._visible = false;
         this.scene.card._visible = false;
      }
      else
      {
         this.thief.checkHits = true;
      }
   }
   function init2()
   {
      if(this.char.avatar.checkItem(this.medallionNum) == true)
      {
         this.ventExit._visible = false;
         delete this.ventExit.onRelease;
         delete this.ventExit.onPress;
      }
      else
      {
         this.ventExit.onRelease = mx.utils.Delegate.create(this, this.clickVent);
      }
      if(this.thief._visible == true)
      {
         this.thief._xscale = -100;
         this.scene.onEnterFrame = mx.utils.Delegate.create(this, this.waitTalkThief);
      }
      else
      {
         delete this.thief.onEnterFrame;
      }
   }
   function waitTalkThief()
   {
      var _loc3_ = this.thief._x - this.char._x;
      if(Math.abs(_loc3_) > 320)
      {
         return;
      }
      delete this.scene.onEnterFrame;
      this.char.targetX = this.char._x;
      _root.takeClick._visible = true;
      this.talkThief();
   }
   function talkThief() /*: 3 */
   {
      this.talkMgr = new TalkMgr(this.scene, this.char);
      this.talkMgr.onTalkDone = mx.utils.Delegate.create(this, this.walkVault);
      this.talkMgr.doSequence([{char: this.thief, phrase: "This forgery is so good,\nno one will ever realize\nthe real card is missing!"}, {char: this.char, phrase: "Ahem!"}, mx.utils.Delegate.create(this, this.turnThief), {char: this.thief, phrase: "Curse you!\nI'm caught redhanded!"}]);
   }
   function turnThief()
   {
      this.thief._xscale = 100;
   }
   function walkVault()
   {
      this.thief.reachedTargetFunction = mx.utils.Delegate.create(this, this.reachedVault);
      this.thief.clickClipTarget(this.scene.vault);
   }
   function reachedVault()
   {
      this.scene.placeFunction = mx.utils.Delegate.create(this, this.tookCard);
      this.thief.action("place");
   }
   function tookCard()
   {
      this.scene.card._visible = false;
      this.thief.reachedTargetFunction = mx.utils.Delegate.create(this, this.reachedStand);
      this.thief.clickClipTarget(this.scene.thiefStand);
   }
   function reachedStand()
   {
      this.thief.sayFunction = mx.utils.Delegate.create(this, this.thiefTalkDone);
      _root.manualSay(this.thief, "But you'll never be\nable to catch up with\nme!");
   }
   function thiefTalkDone()
   {
      this.thief.clickClipTarget(this.ventExit);
      this.scene.onEnterFrame = mx.utils.Delegate.create(this, this.waitThiefExit);
   }
   function waitThiefExit()
   {
      if(this.thief.hitTest(this.ventExit) && Math.abs(this.thief._y - this.ventExit._y) < 20)
      {
         delete this.scene.onEnterFrame;
         this.thief._visible = false;
         delete this.thief.onEnterFrame;
         this.scene.panChar = this.char;
         this.char.avatar.completeEvent("nightwatch_comingSoon");
         _root.takeClick._visible = false;
      }
   }
   function clickVent()
   {
      this.char.clickClipTarget(this.ventExit);
      this.ventExit.onEnterFrame = mx.utils.Delegate.create(this, this.waitVent);
   }
   function waitVent()
   {
      if(this.char.targetClip != this.ventExit)
      {
         delete this.ventExit.onEnterFrame;
         return;
      }
      if(this.char.hitTest(this.ventExit) && Math.abs(this.char._y - this.ventExit._y) < 20)
      {
         delete this.ventExit.onEnterFrame;
         this.char.exitRoom(this.ventExit);
      }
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
      this.thief = this.scene.char1;
      _root.nextFrame();
   }
}
