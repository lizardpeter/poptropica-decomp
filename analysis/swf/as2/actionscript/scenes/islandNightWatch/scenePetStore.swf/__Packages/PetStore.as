class PetStore extends NightWatchScene
{
   var _piranhaGame;
   var _player;
   var char;
   var parrot1;
   var parrot2;
   var scene;
   var sharedContent;
   var snake;
   var bBonusCardActive = false;
   var bBonusCardShown = false;
   var CARD_ID = 9;
   function PetStore(container, base)
   {
      super(container,base);
      this.scene = container.scene;
   }
   function destroy()
   {
      super.destroy();
   }
   function create()
   {
      super.create();
      var _loc3_ = super.sceneContainer.panBoundingBox;
      super.baseGround = 536;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "Pet Store";
      super.roomNo = 774;
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.fgVector,super.sceneContainer.fg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bgVector,super.sceneContainer.bg,super.rightLimit,super.downLimit);
      utils.ImageUtils.convertToTiledBitmap(super.sceneContainer.bdVector,super.sceneContainer.bd,super.rightLimit,super.downLimit);
      this._player = super.characterManager.addPlayer(super.sceneContainer.char);
      super.characterManager.load();
   }
   function initChars()
   {
      super.initChars();
      super.base.nextFrame();
   }
   function blink(eye1, eye2)
   {
      var _loc2_;
      if(Math.random() < 0.2)
      {
         _loc2_ = 0.1;
      }
      else
      {
         _loc2_ = Math.random() * 5;
      }
      com.greensock.TweenMax.delayedCall(_loc2_,this.blink,[eye1,eye2],this);
      eye1.play();
      if(eye2 != undefined)
      {
         eye2.play();
      }
   }
   function init()
   {
      this.parrot1 = super.sceneContainer.parrot1;
      this.parrot1.onRollOver = _root.useArrow;
      this.parrot1.onRelease = Delegate.create(this,this.onParrot1Release);
      this.parrot2 = super.sceneContainer.parrot2;
      this.parrot2.onRelease = Delegate.create(this,this.onParrot2Release);
      this.parrot2.onRollOver = _root.useArrow;
      this.snake = super.sceneContainer.snake;
      super.sceneContainer.onEnterFrame = Delegate.create(this,this.update);
      super.sceneContainer.parrotSpeakDummy1.isPlayer = true;
      super.sceneContainer.parrotSpeakDummy1.coordinates = new Object();
      super.sceneContainer.parrotSpeakDummy1.talkHeight = 0;
      super.sceneContainer.parrotSpeakDummy2.isPlayer = true;
      super.sceneContainer.parrotSpeakDummy2.coordinates = new Object();
      super.sceneContainer.parrotSpeakDummy2.talkHeight = 0;
      var _loc4_ = false;
      if(this.sharedContent.alertStage >= 5 || _loc4_)
      {
         super.sceneContainer.snakeCageHit.onEnterFrame = Delegate.create(this,this.checkHitSnakeCage);
         super.sceneContainer.snake._visible = false;
      }
      if(_loc4_ || this.sharedContent.alertStage == 5 && !super.avatar.checkEvent("nightwatch_fedSnake"))
      {
         this.sharedContent.forceLightsOff = true;
         super.manualSay(super.sceneContainer.parrotSpeakDummy1,"Not a peep\n out of you!");
         super.sceneContainer.parrotSpeakDummy1.sayFunction = Delegate.create(this,this.parrot2Dialog);
         _root.takeClick._visible = true;
         this.sharedContent.forceLightsOff = true;
      }
      else
      {
         super.sceneContainer.fg.mcDark._visible = false;
      }
      if(this.char.avatar.checkEvent("nightwatch_startedBonusQuest") && !this.char.avatar.checkEvent("nighwatch_completedBonusQuest"))
      {
         this.scene.onBonusQuestLoaded = Delegate.create(this,this.bonusQuestLoaded);
      }
      else
      {
         super.sceneContainer.mcPiranhasGame._visible = false;
      }
      this.blink(this.snake.head.eye1,this.snake.head.eye2);
      this.blink(super.sceneContainer.sharkEye);
      this.blink(super.sceneContainer.mouseEye);
   }
   function onParrot1Release()
   {
      super.manualSay(super.sceneContainer.parrotSpeakDummy1,"Squawk! Back in \nthe cage, you stupid \nbird! Squawk!");
   }
   function onParrot2Release()
   {
      super.manualSay(super.sceneContainer.parrotSpeakDummy2,"Sorry, no \nrefunds! Squawk!");
   }
   function bonusQuestLoaded(bonusInterface)
   {
      var _loc3_;
      if(this.char.avatar.checkEvent("nightwatch_startedBonusQuest"))
      {
         _loc3_ = false;
         if(!bonusInterface.hasCard(this.CARD_ID))
         {
            _loc3_ = true;
         }
         if(_loc3_)
         {
            super.sceneContainer.mcPiranhasNormal._visible = false;
            this._piranhaGame = new PetStorePiranhaGame(super.sceneContainer.mcPiranhasGame);
            this._piranhaGame.init(this);
         }
         else
         {
            super.sceneContainer.mcPiranhasGame._visible = false;
         }
      }
   }
   function bonusItemWon()
   {
      var _loc3_ = super.sceneContainer.mcPiranhasGame.item;
      this.sharedContent.getBonusInterface().collectCard(this.CARD_ID,_loc3_);
   }
   function checkHitSnakeCage()
   {
      if(super.sceneContainer.snakeCageHit.hitTest(_root.camera.scene.char))
      {
         delete super.sceneContainer.snakeCageHit.onEnterFrame;
         super.manualSay(this._player.clip,"I wonder where \nthe snake went.");
         if(!super.avatar.checkEvent("nightwatch_snakeIsMissing"))
         {
            super.avatar.completeEvent("nightwatch_snakeIsMissing");
            super.avatar.completeEvent("nightwatch_alert5_sp");
            this.sharedContent.incomingCallEvent("petShopOwner","snakeGone");
         }
      }
   }
   function parrot2Dialog()
   {
      super.sceneContainer.parrotSpeakDummy2.sayFunction = Delegate.create(this,this.parrotDialogComplete);
      super.manualSay(super.sceneContainer.parrotSpeakDummy2,"One more step\n and it’s into\n the cage with you!");
   }
   function parrotDialogComplete()
   {
      super.sceneContainer.fg.mcDark._visible = false;
      _root.takeClick._visible = false;
      this.sharedContent.forceLightsOff = false;
   }
   function update()
   {
      this.trackPlayerWithEye(super.sceneContainer.sharkEye);
      this.trackPlayerWithEye(super.sceneContainer.mouseEye);
   }
   function trackPlayerWithEye(mc)
   {
      var _loc3_ = Math.atan((this._player.clip._y - mc._y) / (this._player.clip._x - mc._x));
      var _loc4_ = 180 * _loc3_ / 3.141592653589793;
      if(this._player.clip._x - mc._x >= 0)
      {
         _loc3_ += 3.141592653589793;
         _loc4_ += 180;
      }
      mc.pupil._rotation = _loc4_;
   }
}
