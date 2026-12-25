class game.Game
{
   var _activeUpgrades;
   var _base;
   var _characterManager;
   var _container;
   var _gameTimer;
   var _isMember;
   var _itemViewer;
   var _itemWon;
   var _lso;
   var _sceneManager;
   var _timerClip;
   var _shift = 0;
   var _totalGuests = 1;
   var _currentVip = 0;
   var _vipDelay = 0;
   var _maxUpgrades = 1;
   var _totalGuestsServed = 0;
   var _vipServed = -1;
   var _campaignName = "TrainPromo";
   var TIMER_ASSET = "externalAssets/timerAntique.swf";
   var GUEST_INCREMENT = 2;
   var MAX_NON_MEMBER_SHIFT = 3;
   var START_POPUP = "Train/promo/start.swf";
   var LOSE_POPUP = "Train/promo/lose.swf";
   var WIN_POPUP = "Train/promo/win.swf";
   var WIN_POPUP_NON_MEMBER = "Train/promo/winNonMembers.swf";
   var UPGRADE_POPUP = "Train/promo/upgrades.swf";
   var MAX_GUESTS = 99;
   var MAX_VIPS = 3;
   var MAX_TOTAL_UPGRADES = 5;
   var BONUS_TIME_ASSET = "bonusTime";
   function Game(container, base)
   {
      this._container = container;
      this._base = base;
      this._lso = SharedObject.getLocal("Char","/");
      this._characterManager = new game.CharacterManager(container,base);
      this._sceneManager = new game.SceneManager(container,base);
      this._characterManager.addEventListener("Won",Delegate.create(this,this.won));
      this._characterManager.addEventListener("GotReward",Delegate.create(this,this.gotReward));
      this._characterManager.addEventListener("GuestFinished",Delegate.create(this,this.addTime));
      this._characterManager.sceneManager = this._sceneManager;
      this._isMember = base.isActiveMember();
      if(!this._isMember)
      {
         this.MAX_TOTAL_UPGRADES = 3;
      }
      this._activeUpgrades = new Object();
      this._activeUpgrades[game.UpgradeType.BUSBOY] = false;
      this._activeUpgrades[game.UpgradeType.COOK] = false;
      this._activeUpgrades[game.UpgradeType.DRINK] = false;
      this._activeUpgrades[game.UpgradeType.HOST] = false;
      this._activeUpgrades[game.UpgradeType.TRAY] = false;
      this._itemViewer = new ItemViewer(this._base.navBar);
   }
   function setUpgrade(upgradeType, activate)
   {
      trace("set upgrade : " + arguments);
      this._activeUpgrades[upgradeType] = activate;
   }
   function getUpgrade(upgradeType)
   {
      return this._activeUpgrades[upgradeType];
   }
   function addEmployee(npc)
   {
      this._characterManager.addEmployee(npc);
   }
   function addPlayer(player)
   {
      this._characterManager.addPlayer(player);
   }
   function addLocation(location)
   {
      this._sceneManager.addUniqueLocation(location);
      if(location.type == game.scene.location.LocationType.ENTRANCE)
      {
         this._characterManager.entrance = location;
      }
      if(location.type == game.scene.location.LocationType.LINE_START)
      {
         this._characterManager.lineStart = location;
      }
      if(location.type == game.scene.location.LocationType.HOSTSTAND)
      {
         this._characterManager.hostStand = location;
      }
   }
   function setup()
   {
      this.syncFromLSO();
      var _loc2_ = 0;
      while(_loc2_ <= this._vipServed)
      {
         this._sceneManager.showVipPortrait(this._characterManager.vipTypes[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      if(this._shift > 0)
      {
         if(this._maxUpgrades > 0)
         {
            this._base.popup(this.UPGRADE_POPUP);
         }
         else
         {
            this.start();
         }
      }
      else
      {
         this._base.popup(this.START_POPUP);
      }
   }
   function start(restart)
   {
      this._vipServed = -1;
      this._sceneManager.activeUpgrades = this._activeUpgrades;
      this._characterManager.activeUpgrades = this._activeUpgrades;
      var _loc2_;
      if(this._shift > 0)
      {
         if(this._timerClip == undefined)
         {
            this.loadTimer();
         }
         _loc2_ = 90000;
         this._gameTimer.startTimer(false,_loc2_,0);
      }
      if(!restart)
      {
         this._sceneManager.start(this._shift);
         this._characterManager.start(this._shift,this._totalGuests,this._currentVip);
      }
      else
      {
         this._sceneManager.restart(this._shift);
         this._characterManager.restart(this._shift,this._totalGuests,this._currentVip);
      }
   }
   function restart()
   {
      this.start(true);
   }
   function beginNextShift()
   {
      this.start();
   }
   function nextShift()
   {
      this._base.char.loadScene("Promo",731,524,"Train");
   }
   function end()
   {
      if(!this._isMember && this._shift < this.MAX_NON_MEMBER_SHIFT || this._isMember)
      {
         if(this._vipServed > -1)
         {
            if(this._currentVip < this.MAX_VIPS + 1)
            {
               this._currentVip = this._currentVip + 1;
            }
            if(this._maxUpgrades < this.MAX_TOTAL_UPGRADES + 1)
            {
               this._maxUpgrades = this._maxUpgrades + 1;
            }
         }
         trace("end _maxUpgrades : " + this._maxUpgrades);
         this._shift = this._shift + 1;
         this._totalGuests += this.GUEST_INCREMENT;
         this._lso.data.trainPromo_shift = this._shift;
         this._lso.data.trainPromo_currentVip = this._currentVip;
         this._lso.data.trainPromo_maxUpgrades = this._maxUpgrades;
         this._lso.data.trainPromo_totalGuests = this._totalGuests;
         this._lso.data.trainPromo_vipServed = this._vipServed;
         this._lso.data.trainPromo_totalGuestsServed = this._totalGuestsServed;
         this._lso.flush();
         return true;
      }
      return false;
   }
   function addTime(event)
   {
      var _loc2_;
      if(this._shift > 0)
      {
         if(this._maxUpgrades >= 5)
         {
            _loc2_ = 15000;
         }
         else if(this._maxUpgrades >= 3)
         {
            _loc2_ = 20000;
         }
         else
         {
            _loc2_ = 30000;
         }
         this._gameTimer.addTime(_loc2_);
         this.showBonusTime(_loc2_ / 1000,- this._base.camera._x + 320,- this._base.camera._y + 130);
      }
   }
   function showBonusTime(time, x, y)
   {
      var _loc3_ = this._container.getNextHighestDepth();
      var _loc2_ = this._container.attachMovie(this.BONUS_TIME_ASSET,this.BONUS_TIME_ASSET + _loc3_,_loc3_,{_x:x,_y:y});
      _loc2_.label.text = "+" + time + " secs";
      caurina.transitions.Tweener.addTween(_loc2_,{_y:y - 100,time:1.5,transition:"linear",onComplete:Delegate.create(_loc2_,removeMovieClip)});
      caurina.transitions.Tweener.addTween(_loc2_,{delay:1,_alpha:0,time:0.4,transition:"linear"});
   }
   function gotReward(event)
   {
      this._vipServed = this._currentVip;
      this._itemWon = event.reward;
      if(!this._base.char.avatar.checkItem(event.reward,"Store"))
      {
         this._base.trackCampaign(this._campaignName,"GotReward",game.character.VipType.names[this._currentVip]);
         this._base.char.avatar.getItem(event.reward,"Store");
         this._itemViewer.add(event.reward);
      }
   }
   function won(event)
   {
      this._gameTimer.stopTimer();
      this._totalGuestsServed += this._totalGuests;
      this._base.trackCampaign(this._campaignName,"Win",this._shift);
      if(this.end())
      {
         _global.setTimeout(Delegate.create(this,this.popup,this.WIN_POPUP),2000);
      }
      else
      {
         _global.setTimeout(Delegate.create(this,this.popup,this.WIN_POPUP_NON_MEMBER),2000);
      }
   }
   function popup(path)
   {
      this._base.popup(path);
   }
   function lost(event)
   {
      this._base.trackCampaign(this._campaignName,"Lose",this._shift);
      this.popup(this.LOSE_POPUP);
   }
   function loadTimer()
   {
      this._timerClip = this._base.navBar.createEmptyMovieClip("timerContainer",this._base.navBar.getNextHighestDepth());
      this._gameTimer = new GameTimer(this._container,this._timerClip,"time",1000,2000,0,false);
      this._gameTimer.loadTimerAsset(this.TIMER_ASSET,290,20,true,25);
      this._gameTimer.addEventListener("TimesUp",Delegate.create(this,this.lost));
      this._gameTimer.startTimer();
   }
   function syncFromLSO()
   {
      if(this._lso.data.trainPromo_shift != undefined)
      {
         this._shift = this._lso.data.trainPromo_shift;
         if(this._lso.data.trainPromo_currentVip != undefined)
         {
            this._currentVip = this._lso.data.trainPromo_currentVip;
         }
         if(this._lso.data.trainPromo_maxUpgrades != undefined)
         {
            this._maxUpgrades = this._lso.data.trainPromo_maxUpgrades;
         }
         if(this._lso.data.trainPromo_totalGuests != undefined)
         {
            this._totalGuests = this._lso.data.trainPromo_totalGuests;
         }
         if(this._lso.data.trainPromo_vipServed != undefined)
         {
            this._vipServed = this._lso.data.trainPromo_vipServed;
         }
         if(this._lso.data.trainPromo_totalGuestsServed != undefined)
         {
            this._totalGuestsServed = this._lso.data.trainPromo_totalGuestsServed;
         }
      }
   }
   function get maxCharacterDepth()
   {
      return Number(this._characterManager.maxDepth);
   }
   function get maxUpgrades()
   {
      if(this._maxUpgrades > this.MAX_TOTAL_UPGRADES)
      {
         return this.MAX_TOTAL_UPGRADES;
      }
      return this._maxUpgrades;
   }
   function get totalGuestsServed()
   {
      return this._totalGuestsServed;
   }
   function get vipServed()
   {
      return this._characterManager.vipTypes[this._vipServed];
   }
   function get itemWon()
   {
      return this._itemWon;
   }
}
