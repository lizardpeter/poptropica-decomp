class GiftStore extends NightWatchScene
{
   var CARD_ID = 6;
   var bWhoopzieWalked = false;
   var bWhoopzieAwarded = false;
   var bWhoopzieUsed = false;
   var aGlobeLights = new Array();
   var aGlobes = new Array();
   var aLightCoords = [[881, 388], [1198, 302], [1325, 302], [1820, 350], [1870, 350], [1920, 350]];
   var bBonusCardShown = false;
   var bBonusCardAwarded = false;
   function GiftStore(container, base)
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
      var _loc3_ = super.__get__sceneContainer().sizeGuide;
      super.__set__baseGround(500);
      super.__set__gravity(1.5);
      super.__set__leftLimit(_loc3_._x);
      super.__set__rightLimit(Math.round(_loc3_._width) + _loc3_._x);
      super.__set__upLimit(_loc3_._y);
      super.__set__downLimit(Math.round(_loc3_._height) + _loc3_._y);
      super.__set__roomName("Gift Store");
      super.__set__roomNo(775);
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
   function init()
   {
      this.cardMC = super.__get__sceneContainer().cardMC;
      trace("cardX = " + this.cardMC._x + " cardY = " + this.cardMC._y);
      this.cardMC._alpha = 0;
      this.camera1 = this.scene.camera1;
      this.camera2 = this.scene.camera2;
      for(var _loc4_ = 1; _loc4_ <= 16; _loc4_++)
      {
         _loc5_ = this.scene["popCan" + _loc4_];
         if(_loc4_ == 1)
         {
            _loc5_.floorY = 120;
         }
         if(_loc4_ >= 2 && _loc4_ <= 6)
         {
            _loc5_.floorY = 190;
         }
         if(_loc4_ >= 7 && _loc4_ <= 11)
         {
            _loc5_.floorY = 110;
         }
         if(_loc4_ == 12)
         {
            _loc5_.floorY = -55;
         }
         if(_loc4_ >= 13 && _loc4_ <= 16)
         {
            _loc5_.floorY = 70;
         }
         _loc5_.onRollOver = _root.useArrow;
         _loc5_.onRelease = _loc5_.popCan;
      }
      for(_loc4_ = 1; _loc4_ <= 3; _loc4_++)
      {
         this.scene["lamp" + _loc4_].initLamp(_loc4_);
         trace("glowBall" + _loc4_ + ".nMaxForkDepth = " + this.scene["glowBall" + _loc4_].nMaxForkDepth);
         this.aGlobes[_loc4_] = new PlazmaGlobe(this.scene["glowBall" + _loc4_], _loc4_);
         this.aGlobes[_loc4_].clickFunc = mx.utils.Delegate.create(this, this.globeClick);
         this.aGlobes[_loc4_].reboltFunc = mx.utils.Delegate.create(this, this.globeRebolt);
      }
      for(_loc4_ = 1; _loc4_ <= 8; _loc4_++)
      {
         _loc6_ = this.scene["whoopzie" + _loc4_];
         _loc6_.gasMC.sprayArrow._visible = _loc6_.fartAnimation._visible = false;
         _loc6_.onRollOver = _root.useArrow;
         _loc6_.onRelease = _loc6_.fart;
         _loc7_ = super.__get__sceneContainer()["dogedoo" + _loc4_];
         _loc7_.onRollOver = _root.useArrow;
         _loc7_.onRelease = mx.utils.Delegate.create(this, this.dooDooSpeach);
      }
      if(this.__get__char().avatar.checkEvent("nightwatch_startedBonusQuest"))
      {
         this.scene.onBonusQuestLoaded = mx.utils.Delegate.create(this, this.bonusQuestLoaded);
         this.sharedContent.loadBonusQuest();
      }
      for(_loc4_ = 1; _loc4_ <= 6; _loc4_++)
      {
         if(_loc4_ < 4)
         {
            _loc8_ = this.sharedContent.overlayLightsMC.attachMovie("globeGlow_MC", "glow" + this.sharedContent.overlayLightsMC.getNextHighestDepth(), this.sharedContent.overlayLightsMC.getNextHighestDepth());
            _loc8_._visible = false;
            this.aGlobeLights.push(_loc8_);
         }
         else
         {
            _loc8_ = this.sharedContent.overlayLightsMC.attachMovie("lavaGlow_MC", "glow" + this.sharedContent.overlayLightsMC.getNextHighestDepth(), this.sharedContent.overlayLightsMC.getNextHighestDepth());
         }
         _loc8_._x = this.aLightCoords[_loc4_ - 1][0];
         _loc8_._y = this.aLightCoords[_loc4_ - 1][1];
      }
      this.scene.onEnterFrame = mx.utils.Delegate.create(this, this.cameraTrack);
      this.bWhoopzieAwarded = super.__get__avatar().checkItem(732);
      this.bWhoopzieUsed = super.__get__avatar().checkEvent("nightwatch_usedWhoopzie");
   }
   function globeRebolt(gMC)
   {
      this.aGlobeLights[gMC.iIndex - 1]._alpha = 80 + Math.random() * 20;
   }
   function globeClick(gMC)
   {
      this.aGlobeLights[gMC.iIndex - 1]._visible = gMC.bBolting;
      trace("globeClick  gMC = " + gMC + " bBolting = " + gMC.bBolting + " light.visible = " + this.aGlobeLights[gMC.iIndex - 1]._visible);
   }
   function bonusQuestLoaded(bonusInterface)
   {
      if(!bonusInterface.hasCard(this.CARD_ID))
      {
         this.scene.popCan1.showAsPopped();
         this.scene.popCan1.canBody._y += 120;
         this.scene.popCan1.canBody._rotation = 90;
         for(_loc4_ = 17; _loc4_ <= 18; _loc4_++)
         {
            _loc3_ = this.scene["popCan" + _loc4_];
            _loc3_.floorY = 80;
            if(_loc4_ == 18)
            {
               _loc3_.bPopWithBonusCard = true;
            }
            _loc3_.onRollOver = _root.useArrow;
            _loc3_.onRelease = _loc3_.popCan;
         }
      }
   }
   function dooDooSpeach()
   {
      _root.manualSay(this.__get__char(), "Gross! No way I'm touching that.");
   }
   function cameraTrack()
   {
      this.camera1._rotation = 90 - Math.atan((_root.char._x - this.camera1._x) / 180) * 180 / 3.141592653589793;
      this.camera2._rotation = 90 - Math.atan((_root.char._x - this.camera2._x) / 180) * 180 / 3.141592653589793;
      if(this.bBonusCardShown && !this.bBonusCardAwarded)
      {
         if(Math.abs(_root.char._x - this.cardMC._x) < 15 && Math.abs(_root.char._y - this.cardMC._y) < 15)
         {
            this.awardCard();
         }
      }
   }
   function showCard(xVal, yVal)
   {
      trace("showCard: xVal = " + xVal);
      this.cardMC._x = this.scene.popCan18._x + xVal;
      this.cardMC._y = this.scene.popCan18._y + yVal;
      this.cardMC._rotation = 90;
      this.cardMC._alpha = 100;
      this.bBonusCardShown = true;
      _root.char.clickClipTarget(this.cardMC);
      this.cardMC.targetFunction = this.awardCard;
   }
   function awardCard()
   {
      if(!this.bBonusCardAwarded)
      {
         trace("awardCard!");
         this.sharedContent.getBonusInterface().collectCard(this.CARD_ID, this.cardMC);
         this.bBonusCardAwarded = true;
      }
   }
}
