class ShooterScene extends ShellScene
{
   var BACKGROUND_ASSET = "background";
   var _successiveKills = 0;
   var _waveKills = 0;
   var _multiplier = 1;
   var _score = 0;
   var _maxShips = [5, 8, 10, 12, 14, 15, 16];
   var _killsPerWave = [25, 50, 70, 100, 140, 200];
   var _wave = 0;
   var _spawnEnemies = false;
   var _waitingForNextWave = false;
   var _totalWaves = 4;
   function ShooterScene(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function init2()
   {
      super.__get__sceneContainer().loadSharedContent();
      this.SCENE_WIDTH = 640;
      this.SCENE_HEIGHT = 480;
      super.init2();
      this.createEnemySequence();
      this.checkSharedContentLoaded();
   }
   function checkSharedContentLoaded()
   {
      if(super.__get__sceneContainer().sharedContent.vomitDepth != undefined)
      {
         utils.Logger.log("*********** Shooter created *************" + arguments, utils.Logger.ALL);
         this._backgroundSceneryContainer = super.__get__sceneContainer().createEmptyMovieClip("backgroundScenery", super.__get__sceneContainer().getNextHighestDepth());
         this._fx_trailsContainer = super.__get__sceneContainer().createEmptyMovieClip("fx_trails", super.__get__sceneContainer().getNextHighestDepth());
         this._playerContainer = super.__get__sceneContainer().createEmptyMovieClip("player", super.__get__sceneContainer().getNextHighestDepth());
         this._fxContainer = super.__get__sceneContainer().createEmptyMovieClip("fx", super.__get__sceneContainer().getNextHighestDepth());
         this._foregroundSceneryContainer = super.__get__sceneContainer().createEmptyMovieClip("foregroundScenery", super.__get__sceneContainer().getNextHighestDepth());
         this._hudContainer = super.__get__container().createEmptyMovieClip("hudContainer", this._container.getNextHighestDepth());
         this._fx_trails = new fx.Pyro(this._fx_trailsContainer);
         this._fx = new fx.Pyro(this._fxContainer);
         _loc5_ = this._hudContainer.attachMovie("hud", "hud", this._hudContainer.getNextHighestDepth());
         this._hud = new Hud(this._base, this._hudContainer, _loc5_, this);
         this._hud.initPointer(this._base.pointer);
         super.__get__eventManager().add(this._hud, "hud", "ReplayPressed", Delegate.create(this, this.replay));
         super.__get__eventManager().add(this._hud, "hud", "ExitPressed", Delegate.create(this, this.exit));
         super.__get__eventManager().add(this._hud, "hud", "StartPressed", Delegate.create(this, this.start));
         super.__get__eventManager().add(this._hud, "hud", "CorrectHighScore", Delegate.create(this, this.handleCorrectHighScore));
         super.__get__eventManager().add(this._hud, "hud", "TokenSpent", Delegate.create(this, this.tokenSpent));
         this._scenery = new Scenery(this._foregroundSceneryContainer, this._backgroundSceneryContainer);
         this._scenery.width = this.SCENE_WIDTH;
         this._scenery.height = this.SCENE_HEIGHT;
         this._scenery.create();
         this._weaponManager = new WeaponManager(this._fxContainer, super.__get__sceneContainer());
         this._weaponManager.width = this.SCENE_WIDTH;
         this._weaponManager.height = this.SCENE_HEIGHT;
         this._itemManager = new ItemManager(this._playerContainer, super.__get__sceneContainer());
         this._itemManager.width = this.SCENE_WIDTH;
         this._itemManager.height = this.SCENE_HEIGHT;
         this._shipManager = new ShipManager(this._playerContainer, super.__get__sceneContainer());
         this._shipManager.width = this.SCENE_WIDTH;
         this._shipManager.height = this.SCENE_HEIGHT;
         this._shipManager.weaponManager = this._weaponManager;
         this._shipManager.itemManager = this._itemManager;
         this._shipManager._fx_trails = this._fx_trails;
         this._shipManager._fx = this._fx;
         super.__get__eventManager().add(this._shipManager, "shipManager", "GameOver", Delegate.create(this, this.handleGameOver));
         super.__get__eventManager().add(this._shipManager, "shipManager", "Kill", Delegate.create(this, this.handleKill));
         super.__get__eventManager().add(this._shipManager, "shipManager", "PlayerHit", Delegate.create(this, this.handlePlayerHit));
         super.__get__eventManager().add(this._shipManager, "shipManager", "BossHit", Delegate.create(this, this.handleBossHit));
         super.__get__eventManager().add(this._shipManager, "shipManager", "GotMultiplierUpgrade", Delegate.create(this, this.increaseMultiplier));
         super.__get__eventManager().add(this._shipManager, "shipManager", "BombBlast", Delegate.create(this, this.handleBombBlast));
         this.createPlayer();
         this.setupInput();
         this._hud.setHighScore(super.__get__sceneContainer().sharedContent.cookie.userData.boardwalkData.highScore);
         this._hud.startAttract();
      }
      else
      {
         _global.setTimeout(Delegate.create(this, this.checkSharedContentLoaded), 100);
      }
   }
   function tokenSpent()
   {
      super.__get__sceneContainer().sharedContent.removeToken();
   }
   function createPlayer()
   {
      this._player = this._shipManager.createPlayer(320, 240, 0);
   }
   function start()
   {
      super.__get__base().tokensHUD._visible = false;
      super.__get__lso().data.thunderVoltReady = false;
      super.__get__lso().flush();
      this._hud.clearPopup();
      this._gameActive = true;
      super.__get__sceneContainer().onEnterFrame = Delegate.create(this, this.update);
      this.setMultiplier(1);
      this._hud.setScore(0);
      this._hud.setHealth(this._player.health);
      this.createEnemies();
      this.nextWave();
   }
   function exit()
   {
      super.__get__char().loadScene("Arcade", 670, 552);
   }
   function replay()
   {
      super.__get__char().loadScene("ThunderVolt");
   }
   function createEnemies()
   {
      this._enemyTimer = _global.setTimeout(Delegate.create(this, this.createEnemies), 1000);
      if(this._spawnEnemies)
      {
         _loc4_ = this.getEnemyLevel();
         _loc5_ = this._maxShips[this._multiplier - 1];
         _loc6_ = undefined;
         _loc3_ = undefined;
         if(this._shipManager.__get__totalEnemies() == 0)
         {
            _loc3_ = this._enemySequence.next();
            if(_loc3_ != null)
            {
               if(_loc3_.__get__boss())
               {
                  this.createBoss(_loc3_.__get__types(), _loc4_);
               }
               else
               {
                  this.createEnemyGroup(_loc3_.__get__types(), _loc4_);
               }
            }
            else
            {
               this.waveComplete();
            }
         }
      }
   }
   function createEnemyGroup(group, level)
   {
      var _loc2_ = undefined;
      for(var _loc3_ = 0; _loc3_ < group.length; _loc3_++)
      {
         _loc2_ = group[_loc3_];
         if(_loc2_ == "mole")
         {
            this.createMoleSquad(level);
         }
         else if(_loc2_ == "spiral")
         {
            this._shipManager.createEnemy("spiral", level, undefined, undefined, true);
         }
         else if(_loc2_ == "spynor")
         {
            this._shipManager.createEnemy("spynor", level, undefined, undefined, true);
         }
         else
         {
            this._shipManager.createEnemy(_loc2_, level);
         }
      }
   }
   function createBoss(group, level)
   {
      this._scenery.showBorder();
      this._hud.showBossWarning();
      _global.setTimeout(Delegate.create(this, this.createEnemyGroup, group, level), 4000);
      _global.setTimeout(Delegate.create(this, this.showBossDamage), 6000);
      this._spawnEnemies = false;
   }
   function showBossDamage()
   {
      this._hud.showDamageBar(true);
   }
   function createMoleSquad(level)
   {
      var _loc3_ = ["left", "right", "top", "bottom"];
      utils.ArrayUtils.shuffleArray(_loc3_);
      this._shipManager.createEnemy("mole", level, undefined, undefined, true, undefined, undefined, _loc3_[0]);
      _global.setTimeout(Delegate.create(this._shipManager, this._shipManager.createEnemy, "mole", level, undefined, undefined, true, undefined, undefined, _loc3_[1]), 500);
      _global.setTimeout(Delegate.create(this._shipManager, this._shipManager.createEnemy, "mole", level, undefined, undefined, true, undefined, undefined, _loc3_[2]), 1000);
      _global.setTimeout(Delegate.create(this._shipManager, this._shipManager.createEnemy, "mole", level, undefined, undefined, true, undefined, undefined, _loc3_[3]), 1500);
   }
   function setupInput()
   {
      this._backgroundSceneryContainer.onPress = Delegate.create(this, this.pressEvent);
      this._backgroundSceneryContainer.onMouseUp = Delegate.create(this, this.releaseEvent);
      this._backgroundSceneryContainer.onRollOver = Delegate.create(this, this.setDefaultCursor);
   }
   function setDefaultCursor()
   {
      this._hud.setPointer("target");
   }
   function setUICursor()
   {
      this._hud.setPointer("click");
   }
   function update()
   {
      if(!super.__get__pausedGame())
      {
         this._shipManager.update();
         this._weaponManager.update();
         this._itemManager.update();
         this._fx_trails.updateTrails(-com.poptropica.models.PopModelConst.__get__gameplayX(), -com.poptropica.models.PopModelConst.__get__gameplayY());
         this._fx.updateParticleBurst();
         this._scenery.update();
         if(this._waitingForNextWave)
         {
            if(this._shipManager.__get__totalEnemies() == 0)
            {
               this.nextWave();
            }
         }
      }
   }
   function pressEvent()
   {
      if(!super.__get__pausedGame() && this._gameActive)
      {
         this._shipManager.pressEvent();
      }
   }
   function releaseEvent()
   {
      if(!super.__get__pausedGame() && this._gameActive)
      {
         this._shipManager.releaseEvent();
      }
   }
   function handleGameOver(event)
   {
      this._gameActive = false;
      this.lose();
   }
   function waveComplete()
   {
      this._spawnEnemies = false;
      this._waitingForNextWave = true;
   }
   function handleKill(event)
   {
      this._successiveKills++;
      this._waveKills++;
      this._score += event.value * this._multiplier;
      this._hud.setScore(this._score);
      if(this._successiveKills == 15 && this._multiplier == 1)
      {
         this.setMultiplier(2);
      }
      else if(this._successiveKills == 30 && this._multiplier == 2)
      {
         this.setMultiplier(3);
      }
      else if(this._successiveKills == 50 && this._multiplier == 3)
      {
         this.setMultiplier(4);
      }
      else if(this._successiveKills == 70 && this._multiplier == 4)
      {
         this.setMultiplier(5);
      }
      else if(this._successiveKills == 100 && this._multiplier == 5)
      {
         this.setMultiplier(6);
      }
      if(event.boss && this._shipManager.__get__totalEnemies() == 0)
      {
         super.track("ThunderVolt", "KilledBoss", String(this._wave));
         this._scenery.hideBorder();
         this._hud.showDamageBar(false);
         this._spawnEnemies = true;
      }
   }
   function nextWave()
   {
      this._waitingForNextWave = false;
      if(this._wave < this._totalWaves)
      {
         this._wave++;
         this._enemySequence.__set__wave(this._wave - 1);
         this._hud.setWave(this._wave);
         this._waveKills = 0;
         this._scenery.setBackgroundFrame(this._wave);
         _global.setTimeout(Delegate.create(this, this.startWave), 2400);
      }
      else
      {
         this.win();
      }
   }
   function startWave()
   {
      this._spawnEnemies = true;
   }
   function handleCorrectHighScore()
   {
      if(!super.__get__char().avatar.checkEvent("boardwalk_wonThunderVolt", "Boardwalk"))
      {
         super.track("ThunderVolt", "BeatScore", String(this._wave));
         super.__get__char().avatar.completeEvent("boardwalk_wonThunderVolt", "Boardwalk");
      }
   }
   function handlePlayerHit(event)
   {
      this._successiveKills = 0;
      this.decreaseMultiplier();
   }
   function handleBossHit(event)
   {
      this._hud.setDamage(event.condition);
   }
   function handleBombBlast(event)
   {
      this._scenery.flashScreen();
   }
   function increaseMultiplier()
   {
      if(this._multiplier < 6)
      {
         this.setMultiplier(this._multiplier + 1);
      }
      else
      {
         this._score += 1000 * this._multiplier;
         this._hud.setScore(this._score);
      }
   }
   function decreaseMultiplier()
   {
      if(this._multiplier > 1)
      {
         this.setMultiplier(this._multiplier - 1);
      }
   }
   function setMultiplier(value)
   {
      this._multiplier = value;
      this._shipManager.__set__multiplier(this._multiplier);
      this._hud.setMultiplier(this._multiplier);
   }
   function win()
   {
      super.track("ThunderVolt", "Win", String(this._wave));
      this.setHighScore(this._score);
      this._hud.win();
   }
   function lose()
   {
      super.track("ThunderVolt", "Lose", String(this._wave));
      this.setHighScore(this._score);
      this._hud.lose();
   }
   function setHighScore(score)
   {
      if(super.__get__sceneContainer().sharedContent.cookie.userData.boardwalkData.highScore == undefined || super.__get__sceneContainer().sharedContent.cookie.userData.boardwalkData.highScore < score)
      {
         super.__get__sceneContainer().sharedContent.cookie.userData.boardwalkData.highScore = score;
         super.__get__char().avatar.setUserField("boardwalkData", super.__get__sceneContainer().sharedContent.cookie.userData.boardwalkData);
         this._hud.setHighScore(score);
      }
   }
   function getEnemyLevel()
   {
      var _loc2_ = 1;
      var _loc3_ = Math.random();
      if(this._multiplier > 5)
      {
         if(_loc3_ > 0.25)
         {
            _loc2_ = 3;
         }
         else if(_loc3_ > 0.1)
         {
            _loc2_ = 2;
         }
      }
      else if(this._multiplier > 4)
      {
         if(_loc3_ > 0.6)
         {
            _loc2_ = 3;
         }
         else if(_loc3_ > 0.25)
         {
            _loc2_ = 2;
         }
      }
      else if(this._multiplier > 2 && _loc3_ > 0.5)
      {
         _loc2_ = 2;
      }
      else if(this._multiplier > 1)
      {
         if(_loc3_ > 0.7)
         {
            _loc2_ = 2;
         }
      }
      else if(_loc3_ > 0.9)
      {
         _loc2_ = 2;
      }
      return _loc2_;
   }
   function createEnemySequence()
   {
      this._enemySequence = new EnemySequence();
      this._enemySequence.add(0, new EnemyGroup(["spiral"]));
      this._enemySequence.add(0, new EnemyGroup(["spiral"]));
      this._enemySequence.add(0, new EnemyGroup(["spiral"]));
      this._enemySequence.add(0, new EnemyGroup(["mole"]));
      this._enemySequence.add(0, new EnemyGroup(["mole"]));
      this._enemySequence.add(0, new EnemyGroup(["mole", "spider"]));
      this._enemySequence.add(0, new EnemyGroup(["spiral", "lizard"]));
      this._enemySequence.add(0, new EnemyGroup(["spider", "spider"]));
      this._enemySequence.add(0, new EnemyGroup(["snake", "spiral"]));
      this._enemySequence.add(0, new EnemyGroup(["triclops"], true));
      this._enemySequence.add(1, new EnemyGroup(["spiral", "spiral"]));
      this._enemySequence.add(1, new EnemyGroup(["spider", "spider", "lizard"]));
      this._enemySequence.add(1, new EnemyGroup(["spiral", "spider"]));
      this._enemySequence.add(1, new EnemyGroup(["mole", "snake"]));
      this._enemySequence.add(1, new EnemyGroup(["mole", "spider", "spider"]));
      this._enemySequence.add(1, new EnemyGroup(["spiral", "spiral", "lizard"]));
      this._enemySequence.add(1, new EnemyGroup(["spider", "spider", "spider"]));
      this._enemySequence.add(1, new EnemyGroup(["snake", "spiral", "spider"]));
      this._enemySequence.add(1, new EnemyGroup(["spiral", "spiral"]));
      this._enemySequence.add(1, new EnemyGroup(["oculous"], true));
      this._enemySequence.add(2, new EnemyGroup(["spider", "spider"]));
      this._enemySequence.add(2, new EnemyGroup(["lizard", "lizard"]));
      this._enemySequence.add(2, new EnemyGroup(["spiral", "spiral", "spiral"]));
      this._enemySequence.add(2, new EnemyGroup(["mole", "spider"]));
      this._enemySequence.add(2, new EnemyGroup(["lizard"]));
      this._enemySequence.add(2, new EnemyGroup(["snake"]));
      this._enemySequence.add(2, new EnemyGroup(["mole", "spiral"]));
      this._enemySequence.add(2, new EnemyGroup(["spider", "spiral"]));
      this._enemySequence.add(2, new EnemyGroup(["spiral", "spiral", "lizard"]));
      this._enemySequence.add(2, new EnemyGroup(["spider", "spider", "spider", "lizard"]));
      this._enemySequence.add(2, new EnemyGroup(["snake", "snake", "spider"]));
      this._enemySequence.add(2, new EnemyGroup(["spiral", "spiral"]));
      this._enemySequence.add(2, new EnemyGroup(["spynor"], true));
      this._enemySequence.add(3, new EnemyGroup(["mole"]));
      this._enemySequence.add(3, new EnemyGroup(["snake", "lizard", "spider"]));
      this._enemySequence.add(3, new EnemyGroup(["spiral", "spiral", "spiral"]));
      this._enemySequence.add(3, new EnemyGroup(["lizard", "lizard", "spider"]));
      this._enemySequence.add(3, new EnemyGroup(["mole", "snake"]));
      this._enemySequence.add(3, new EnemyGroup(["snake", "snake"]));
      this._enemySequence.add(3, new EnemyGroup(["lizard", "lizard"]));
      this._enemySequence.add(3, new EnemyGroup(["spiral", "lizard", "spider"]));
      this._enemySequence.add(3, new EnemyGroup(["spider", "spider", "spiral"]));
      this._enemySequence.add(3, new EnemyGroup(["snake", "snake", "snake"]));
      this._enemySequence.add(3, new EnemyGroup(["lizard", "lizard", "lizard"]));
      this._enemySequence.add(3, new EnemyGroup(["spiral", "spiral"]));
      this._enemySequence.add(3, new EnemyGroup(["phasor"], true));
   }
}
