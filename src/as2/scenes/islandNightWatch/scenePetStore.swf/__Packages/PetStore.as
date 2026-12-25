class PetStore extends NightWatchScene
{
   var bBonusCardActive = false;
   var bBonusCardShown = false;
   var CARD_ID = 9;
   function PetStore(container, base)
   {
      super(container, base);
      this.scene = container.scene;
   }
   function destroy()
   {
      super.destroy();
   }
   function create()
   {
      super.create();
      var _loc3_ = super.__get__sceneContainer().panBoundingBox;
      super.__set__baseGround(536);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Pet Store");
      super.__set__roomNo(774);
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().fgVector, super.__get__sceneContainer().fg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bgVector, super.__get__sceneContainer().bg, super.__get__rightLimit(), super.__get__downLimit());
      utils.ImageUtils.convertToTiledBitmap(super.__get__sceneContainer().bdVector, super.__get__sceneContainer().bd, super.__get__rightLimit(), super.__get__downLimit());
      this._player = super.__get__characterManager().addPlayer(super.__get__sceneContainer().char);
      super.__get__characterManager().load();
   }
   function initChars()
   {
      super.initChars();
      super.__get__base().nextFrame();
   }
   function blink(eye1, eye2)
   {
      var _loc2_ = undefined;
      if(Math.random() < 0.2)
      {
         _loc2_ = 0.1;
      }
      else
      {
         _loc2_ = Math.random() * 5;
      }
      com.greensock.TweenMax.delayedCall(_loc2_, this.blink, [eye1, eye2], this);
      eye1.play();
      if(eye2 != undefined)
      {
         eye2.play();
      }
   }
   function init()
   {
      this.parrot1 = super.__get__sceneContainer().parrot1;
      this.parrot1.onRollOver = _root.useArrow;
      this.parrot1.onRelease = Delegate.create(this, this.onParrot1Release);
      this.parrot2 = super.__get__sceneContainer().parrot2;
      this.parrot2.onRelease = Delegate.create(this, this.onParrot2Release);
      this.parrot2.onRollOver = _root.useArrow;
      this.snake = super.__get__sceneContainer().snake;
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.update);
      super.__get__sceneContainer().parrotSpeakDummy1.isPlayer = true;
      super.__get__sceneContainer().parrotSpeakDummy1.coordinates = new Object();
      super.__get__sceneContainer().parrotSpeakDummy1.talkHeight = 0;
      super.__get__sceneContainer().parrotSpeakDummy2.isPlayer = true;
      super.__get__sceneContainer().parrotSpeakDummy2.coordinates = new Object();
      super.__get__sceneContainer().parrotSpeakDummy2.talkHeight = 0;
      var _loc4_ = false;
      if(this.sharedContent.alertStage >= 5 || _loc4_)
      {
         super.__get__sceneContainer().snakeCageHit.onEnterFrame = Delegate.create(this, this.checkHitSnakeCage);
         super.__get__sceneContainer().snake._visible = false;
      }
      if(_loc4_ || this.sharedContent.alertStage == 5 && !super.__get__avatar().checkEvent("nightwatch_fedSnake"))
      {
         this.sharedContent.forceLightsOff = true;
         super.manualSay(super.__get__sceneContainer().parrotSpeakDummy1, "Not a peep\n out of you!");
         super.__get__sceneContainer().parrotSpeakDummy1.sayFunction = Delegate.create(this, this.parrot2Dialog);
         _root.takeClick._visible = true;
         this.sharedContent.forceLightsOff = true;
      }
      else
      {
         super.__get__sceneContainer().fg.mcDark._visible = false;
      }
      if(this.__get__char().avatar.checkEvent("nightwatch_startedBonusQuest") && !this.__get__char().avatar.checkEvent("nighwatch_completedBonusQuest"))
      {
         this.scene.onBonusQuestLoaded = Delegate.create(this, this.bonusQuestLoaded);
      }
      else
      {
         super.__get__sceneContainer().mcPiranhasGame._visible = false;
      }
      this.blink(this.snake.head.eye1, this.snake.head.eye2);
      this.blink(super.__get__sceneContainer().sharkEye);
      this.blink(super.__get__sceneContainer().mouseEye);
   }
   function onParrot1Release()
   {
      super.manualSay(super.__get__sceneContainer().parrotSpeakDummy1, "Squawk! Back in \nthe cage, you stupid \nbird! Squawk!");
   }
   function onParrot2Release()
   {
      super.manualSay(super.__get__sceneContainer().parrotSpeakDummy2, "Sorry, no \nrefunds! Squawk!");
   }
   function bonusQuestLoaded(bonusInterface)
   {
      if(this.__get__char().avatar.checkEvent("nightwatch_startedBonusQuest"))
      {
         _loc3_ = false;
         if(!bonusInterface.hasCard(this.CARD_ID))
         {
            _loc3_ = true;
         }
         if(_loc3_)
         {
            super.__get__sceneContainer().mcPiranhasNormal._visible = false;
            this._piranhaGame = new PetStorePiranhaGame(super.__get__sceneContainer().mcPiranhasGame);
            this._piranhaGame.init(this);
         }
         else
         {
            super.__get__sceneContainer().mcPiranhasGame._visible = false;
         }
      }
   }
   function bonusItemWon()
   {
      var _loc3_ = super.__get__sceneContainer().mcPiranhasGame.item;
      this.sharedContent.getBonusInterface().collectCard(this.CARD_ID, _loc3_);
   }
   function checkHitSnakeCage()
   {
      if(super.__get__sceneContainer().snakeCageHit.hitTest(_root.camera.scene.char))
      {
         delete super.__get__sceneContainer().snakeCageHit.onEnterFrame;
         super.manualSay(this._player.__get__clip(), "I wonder where \nthe snake went.");
         if(!super.__get__avatar().checkEvent("nightwatch_snakeIsMissing"))
         {
            super.__get__avatar().completeEvent("nightwatch_snakeIsMissing");
            super.__get__avatar().completeEvent("nightwatch_alert5_sp");
            this.sharedContent.incomingCallEvent("petShopOwner", "snakeGone");
         }
      }
   }
   function parrot2Dialog()
   {
      super.__get__sceneContainer().parrotSpeakDummy2.sayFunction = Delegate.create(this, this.parrotDialogComplete);
      super.manualSay(super.__get__sceneContainer().parrotSpeakDummy2, "One more step\n and it’s into\n the cage with you!");
   }
   function parrotDialogComplete()
   {
      super.__get__sceneContainer().fg.mcDark._visible = false;
      _root.takeClick._visible = false;
      this.sharedContent.forceLightsOff = false;
   }
   function update()
   {
      this.trackPlayerWithEye(super.__get__sceneContainer().sharkEye);
      this.trackPlayerWithEye(super.__get__sceneContainer().mouseEye);
   }
   function trackPlayerWithEye(mc)
   {
      var _loc3_ = Math.atan((this._player.__get__clip()._y - mc._y) / (this._player.__get__clip()._x - mc._x));
      var _loc4_ = 180 * _loc3_ / 3.141592653589793;
      if(this._player.__get__clip()._x - mc._x >= 0)
      {
         _loc3_ += 3.141592653589793;
         _loc4_ += 180;
      }
      mc.pupil._rotation = _loc4_;
   }
}
