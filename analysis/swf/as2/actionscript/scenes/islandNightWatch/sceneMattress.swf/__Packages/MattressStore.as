class MattressStore extends NightWatchScene
{
   var _player;
   var _yscale;
   var a;
   var bedFrame1;
   var bedFrame2;
   var bedFrameWall1;
   var bedFrameWall2;
   var cardMC;
   var char;
   var damp;
   var lastScale;
   var mattress;
   var onEnterFrame;
   var scene;
   var sharedContent;
   var spring6;
   var spring14;
   var v;
   var CARD_ID = 5;
   var bBonusCardActive = false;
   var bBonusCardShown = false;
   var bBonusCardAwarded = false;
   function MattressStore(container, base)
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
      var _loc3_ = super.sceneContainer.sizeGuide;
      _loc3_._alpha = 0;
      super.baseGround = 1199;
      super.gravity = 1.5;
      super.leftLimit = _loc3_._x;
      super.rightLimit = Math.floor(_loc3_._width) + _loc3_._x;
      super.upLimit = _loc3_._y;
      super.downLimit = Math.floor(_loc3_._height) + _loc3_._y;
      super.roomName = "Mattress Store";
      super.roomNo = 780;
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
   function init()
   {
      this.cardMC = this.scene.card_MC;
      this.cardMC._visible = false;
      this.bedFrameWall1 = this.scene.bedFrameWall1;
      this.bedFrameWall2 = this.scene.bedFrameWall2;
      this.spring6 = this.scene.spring6;
      this.spring14 = this.scene.spring14;
      this.bedFrame1 = this.scene.bedFrame1;
      this.bedFrame2 = this.scene.bedFrame2;
      this.scene.stack6 = this.scene.bedFrame1.mattress;
      this.scene.stack14 = this.scene.bedFrame2.mattress;
      var _loc2_ = 1;
      while(_loc2_ <= 15)
      {
         this.scene["spring" + _loc2_].mattress = this.scene["stack" + _loc2_];
         utils.ImageUtils.convertToBitmap(this.scene["spring" + _loc2_].mattress.m,true);
         this.scene["spring" + _loc2_].bounceFunction = this.bounceMattress;
         this.scene["spring" + _loc2_]._visible = false;
         _loc2_ = _loc2_ + 1;
      }
      this.scene.onEnterFrame = Delegate.create(this,this.checkCharHits);
      this.scene.bedFrameWall1._alpha = 0;
      this.scene.bedFrameWall2._alpha = 0;
      for(var _loc3_ in this.scene)
      {
         if(this.scene[_loc3_].id == "hit")
         {
            this.scene[_loc3_]._alpha = 0;
         }
      }
      if(this.char.avatar.checkEvent("nightwatch_startedBonusQuest"))
      {
         trace("started Quest!!!!!!!!!!!!!!!!!!!!!");
         this.scene.onBonusQuestLoaded = Delegate.create(this,this.bonusQuestLoaded);
         this.sharedContent.loadBonusQuest();
      }
   }
   function bonusQuestLoaded(bonusInterface)
   {
      trace("loaded BQ");
      if(!bonusInterface.hasCard(this.CARD_ID))
      {
         this.bBonusCardActive = true;
      }
   }
   function checkCharHits()
   {
      if(_root.char.currentHit == this.scene.topLeftFloorHit)
      {
         this.scene.topLeftFG._visible = true;
      }
      else
      {
         this.scene.topLeftFG._visible = false;
      }
      if(this.bBonusCardActive)
      {
         if(!this.bBonusCardShown)
         {
            if(_root.char._y < 660 && _root.char._y > 550 && _root.char._x < 250)
            {
               trace("showing card");
               this.bBonusCardShown = true;
               this.cardMC._visible = true;
               this.cardMC.gotoAndPlay(2);
            }
         }
         else if(!this.bBonusCardAwarded)
         {
            if(Math.abs(_root.char._y - 825) < 5 && Math.abs(_root.char._x - 155) < 20)
            {
               this.awardBaseballCard();
            }
         }
      }
      var _loc3_;
      if(_root.char.currentWallHit == this.bedFrameWall1)
      {
         _loc3_ = this._player.clip._x >= this.bedFrame1._x ? -1.5 : 1.5;
         this.bedFrameWall1._x = this.spring6._x = this.bedFrame1._x += _loc3_;
      }
      if(_root.char.currentWallHit == this.bedFrameWall2)
      {
         _loc3_ = this._player.clip._x >= this.bedFrame2._x ? -1.5 : 1.5;
         this.bedFrameWall2._x = this.spring14._x = this.bedFrame2._x += _loc3_;
      }
   }
   function awardBaseballCard()
   {
      if(!this.bBonusCardAwarded)
      {
         trace("awardCard!");
         this.sharedContent.getBonusInterface().collectCard(this.CARD_ID,this.cardMC);
         this.bBonusCardAwarded = true;
      }
   }
   function bounceMattress()
   {
      if(this.mattress != null)
      {
         this.mattress.a = 0;
         this.mattress.damp = 0.93;
         this.mattress.v = 50;
         this.mattress.lastScale = 50;
         this.mattress.onEnterFrame = function()
         {
            this.a = (100 - this._yscale) / 2;
            this.v += this.a;
            this.v *= this.damp;
            this._yscale += this.v;
            if(Math.abs(this.lastScale - 100) < 1 && Math.abs(this._yscale - 100) < 1)
            {
               this._yscale = 100;
               delete this.onEnterFrame;
            }
            this.lastScale = this._yscale;
         };
      }
   }
}
