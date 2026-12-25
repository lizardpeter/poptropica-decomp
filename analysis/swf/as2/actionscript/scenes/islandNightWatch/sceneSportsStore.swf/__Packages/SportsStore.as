class SportsStore extends NightWatchScene
{
   var _parent;
   var ballGun;
   var batRack;
   var char;
   var downLimit;
   var hitGrid;
   var punchingBag;
   var rightLimit;
   var scene;
   var sceneContainer;
   var sharedContent;
   var CARD_ID = 1;
   function SportsStore(cam, base)
   {
      super(cam,base);
      this.scene = cam.scene;
   }
   function create()
   {
      super.create();
      var _loc3_ = super.sceneContainer.sizeGuide;
      super.baseGround = 670;
      super.gravity = 1.5;
      super.leftLimit = 0;
      super.rightLimit = Math.round(_loc3_._width) + _loc3_._x;
      super.upLimit = 0;
      super.downLimit = Math.round(_loc3_._height) + _loc3_._y;
      super.roomName = "SportsStore";
      super.roomNo = 773;
      this.sceneContainer.sizeGuide._visible = false;
      utils.ImageUtils.convertToTiledBitmap(this.sceneContainer.bgVector,this.sceneContainer.bg,this.rightLimit,this.downLimit);
      super.characterManager.addPlayer(super.sceneContainer.char);
      super.characterManager.load();
   }
   function init()
   {
      var _loc3_ = this.scene.mallExit;
      _loc3_.desc = ["MallLeft",1061,1355];
      _loc3_.labelText = "EXIT";
      _loc3_.angle = 360;
      this.ballGun = this.scene.ballGun;
      this.ballGun.init();
      this.ballGun.shootFunc = mx.utils.Delegate.create(this,this.gunFired);
      this.ballGun.doneFunc = mx.utils.Delegate.create(this,this.gunDone);
      this.hitGrid = new HitGrid();
      this.hitGrid.init(this.scene);
      var _loc4_ = this.scene.gunClick;
      _loc4_.onRelease = this.makeClick();
      _loc4_.onRollOver = _root.useArrow;
      _loc4_.targetFunction = mx.utils.Delegate.create(this,this.startGun);
      this.punchingBag = this.scene.punchingBag;
      this.punchingBag.init(this.char,this.scene.punchHit);
      this.batRack = new BatRack(this.scene,this.hitGrid.getObjects());
      var _loc5_ = this.char.avatar;
      if(_loc5_.checkEvent("nightwatch_completedBonusQuest"))
      {
         this.scene.bonusCard._visible = false;
      }
      else if(_loc5_.checkEvent("nightwatch_startedBonusQuest"))
      {
         this.scene.onBonusQuestLoaded = mx.utils.Delegate.create(this,this.bonusQuestLoaded);
      }
      else
      {
         this.scene.bonusCard._visible = false;
      }
   }
   function bonusQuestLoaded(bonusInterface)
   {
      if(bonusInterface.hasCard(this.CARD_ID))
      {
         this.scene.bonusCard._visible = false;
      }
      else
      {
         this.scene.bonusCard._visible = true;
         this.batRack.onBallHit = mx.utils.Delegate.create(this,this.onBonusBallHit);
         this.scene.bonusCard.init(mx.utils.Delegate.create(this,this.takeCard));
      }
   }
   function init2()
   {
      this.scene.onEnterFrame = mx.utils.Delegate.create(this,this.update);
      var _loc3_ = this.scene.bike;
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onRelease = this.makeClick();
      _loc3_.targetFunction = mx.utils.Delegate.create(this,this.toggleBike);
   }
   function toggleBike()
   {
      if(this.scene.bike.playerIsOn == false)
      {
         this.scene.bike.playerOn(this.char);
      }
   }
   function takeCard(card)
   {
      this.sharedContent.getBonusInterface().collectCard(this.CARD_ID,card);
   }
   function onBonusBallHit(b)
   {
      if(this.scene.bonusCard.dropped == true)
      {
         delete this.batRack.onBallHit;
         return undefined;
      }
      if(this.scene.panChar != this.char)
      {
         return undefined;
      }
      var _loc7_ = this.scene.bonusCard._x - b._x;
      var _loc8_ = this.scene.bonusCard._y - b._y;
      if(Math.abs(_loc7_) < 4 || Math.abs(b.vx) < 1)
      {
         return undefined;
      }
      if(Math.abs(b.vx) < 4)
      {
         b.vx *= 2;
      }
      var _loc5_ = 1 - Ball.DAMP;
      var _loc4_ = 1 - _loc5_ * _loc7_ / b.vx;
      if(_loc4_ <= 0)
      {
         return undefined;
      }
      var _loc6_ = (- Math.log(_loc4_)) / _loc5_;
      if(_loc6_ <= 0)
      {
         return undefined;
      }
      _loc4_ = Math.exp((- _loc5_) * _loc6_) - 1;
      if(_loc4_ == 0)
      {
         return undefined;
      }
      b.vy = 1 / _loc5_ - (_loc8_ * _loc5_ - _loc6_) / _loc4_;
      _root.trc("vy: " + b.vy);
      this.scene.bonusCard.trackBall(b);
   }
   function update()
   {
      this.hitGrid.update();
   }
   function startGun()
   {
      this.ballGun.turnOn();
      this.scene.gunClick._visible = false;
   }
   function gunDone()
   {
      this.scene.gunClick._visible = true;
   }
   function gunFired(b)
   {
      this.hitGrid.addObj(b);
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
      _root.nextFrame();
   }
}
