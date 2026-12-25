class ActorManager
{
   var dispatchEvent;
   var mActorContainer;
   var mBuildingManager;
   var mContainer;
   var mEnemy;
   var mGroup;
   var mPlayer;
   var mPyro;
   var mPyroContainer;
   var mSpawnEnemyTimer;
   var mWaterLevelClip;
   var mPlayerFiring = false;
   var mTotalEnemies = 0;
   var mMaxEnemies = 1;
   var mMaxEnemiesAttacking = 2;
   var mTotalEnemiesAttacking = 0;
   var mEffectsUpdateCounter = 0;
   var mTotalKills = 0;
   var mInGame = false;
   var mAllowEnemySpawn = false;
   var mEasyMode = false;
   var PLAYER_MAX_VELOCITY = 15;
   var ENEMY_MAX_VELOCITY = 14.3;
   var PLAYER_ACCELERATION = 0.8;
   var ENEMY_ACCELERATION = 0.65;
   var PLAYER_MAX_DAMAGE = 80;
   var ENEMY_MAX_DAMAGE = 180;
   var PLAYER_ROTATION_RATE = 5;
   var ENEMY_ROTATION_RATE = 3.5;
   var PLAYER_BULLET_DAMAGE = 1;
   var ENEMY_BULLET_DAMAGE = 1;
   var PLAYER_INIT_X = -240;
   var PLAYER_INIT_Y = 240;
   var EFFECTS_UPDATE_WAIT = 1;
   var MAX_KILLS = 5;
   var MIN_ENEMY_SPAWN_TIME = 3600;
   var MAX_ENEMY_SPAWN_TIME = 5000;
   var GAME_WIN_WAIT = 1000;
   var ENEMY_FLY_RANGE = 150;
   var WATER_USE_RATE = 0.45;
   function ActorManager(container)
   {
      utils.Logger.log("ActorManager :: init : " + container,utils.Logger.ALL);
      this.mContainer = container;
      this.mActorContainer = this.mContainer.createEmptyMovieClip("ActorContainer",this.mContainer.getNextHighestDepth());
      this.mPyroContainer = this.mContainer.createEmptyMovieClip("PyroContainer",this.mContainer.getNextHighestDepth());
      this.mActorContainer.onMouseDown = Delegate.create(this,this.mouseDownEvent);
      this.mActorContainer.onMouseUp = Delegate.create(this,this.mouseUpEvent);
      this.mPyro = new fx.Pyro(this.mPyroContainer);
      this.mGroup = new GroupManager();
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      var _loc3_ = this.mGroup.getAllElements();
      var _loc4_;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = _loc3_[_loc2_];
         _loc4_.removeEventListener("HitPlayer",this.hitPlayerEvent);
         _loc2_ = _loc2_ + 1;
      }
      this.mGroup.applyToAll("destroy");
      this.mGroup.deleteAllElements();
   }
   function update(cameraOffset)
   {
      if(this.mInGame)
      {
         this.mGroup.groupApply(0,"update",[cameraOffset]);
         if(this.mPlayerFiring && !this.mEasyMode)
         {
            if(this.mWaterLevelClip._xscale > 1)
            {
               this.mWaterLevelClip._xscale -= this.WATER_USE_RATE;
            }
            else
            {
               this.mWaterLevelClip._xscale = 0;
               this.mPlayer.ceaseFire();
            }
         }
         this.checkEnemyHits();
      }
   }
   function setWaterLevelUIClip(clip)
   {
      this.mWaterLevelClip = clip;
   }
   function clear()
   {
      this.mGroup.applyToAll("destroy");
      this.mGroup.deleteAllElements();
      this.mTotalKills = 0;
      this.mTotalEnemies = 0;
      this.mPlayerFiring = false;
   }
   function start()
   {
      trace("ActorManager :: start()");
      this.mPlayer = Player(this.add(new flash.geom.Point(this.PLAYER_INIT_X,this.PLAYER_INIT_Y),true));
      this.beginGame();
      this.mPlayer.setRotation(90);
      this.mAllowEnemySpawn = true;
      this.createEnemy();
      this.spawnEnemyTimer();
   }
   function setEasyMode(turnOn)
   {
      this.mEasyMode = turnOn;
      if(this.mEasyMode)
      {
         this.ENEMY_MAX_DAMAGE = 100;
      }
      else
      {
         this.ENEMY_MAX_DAMAGE = 160;
      }
   }
   function setBuildingManager(manager)
   {
      this.mBuildingManager = manager;
   }
   function createEnemy(isRedBaron)
   {
      var _loc3_ = this.add(new flash.geom.Point(utils.Utils.pickRandomNumber([-100,DragonBattle.GAME_AREA_WIDTH + 100]),-100),false);
      this.mEnemy = Enemy(_loc3_);
      var _loc2_ = this.mBuildingManager.getIdealTarget();
      if(_loc2_ != null)
      {
         this.mEnemy.setBuildingTarget(_loc2_);
      }
      this.mTotalEnemies = this.mTotalEnemies + 1;
      return _loc3_.getID();
   }
   function add(pos, isPlayer)
   {
      var _loc2_;
      if(isPlayer)
      {
         _loc2_ = new Player(this.mActorContainer,pos,"head");
         _loc2_.setMaxVelocity(this.PLAYER_MAX_VELOCITY);
         _loc2_.setAcceleration(this.PLAYER_ACCELERATION);
         _loc2_.setMaxDamage(this.PLAYER_MAX_DAMAGE);
         _loc2_.setBulletDamage(this.PLAYER_BULLET_DAMAGE);
         _loc2_.setRotationRate(this.PLAYER_ROTATION_RATE);
      }
      else
      {
         _loc2_ = new Enemy(this.mActorContainer,pos,"enemy_head");
         _loc2_.setMaxVelocity(this.ENEMY_MAX_VELOCITY);
         _loc2_.setAcceleration(this.ENEMY_ACCELERATION);
         _loc2_.setMaxDamage(this.ENEMY_MAX_DAMAGE);
         _loc2_.setBulletDamage(this.ENEMY_BULLET_DAMAGE);
         _loc2_.setRotationRate(this.ENEMY_ROTATION_RATE);
         _loc2_.addEventListener("HitPlayer",Delegate.create(this,this.hitPlayerEvent));
         Enemy(_loc2_).setTarget(this.mPlayer);
      }
      _loc2_.addEventListener("MaxDamage",Delegate.create(this,this.maxDamageEvent));
      _loc2_.addEventListener("Crash",Delegate.create(this,this.crashEvent));
      _loc2_.setID(this.mGroup.addElement(_loc2_));
      _loc2_.setBuildingManager(this.mBuildingManager);
      _loc2_.create();
      return _loc2_;
   }
   function getClip()
   {
      return this.mActorContainer;
   }
   function getEnemy()
   {
      return this.mEnemy;
   }
   function getPlayer()
   {
      return this.mPlayer;
   }
   function spawnEnemyTimer()
   {
      var _loc3_;
      if(this.mTotalEnemies < this.mMaxEnemies && this.mAllowEnemySpawn)
      {
      }
      this.updateEnemyTargets(_loc3_);
      this.mSpawnEnemyTimer = _global.setTimeout(Delegate.create(this,this.spawnEnemyTimer),utils.Utils.getRandomNumber(this.MIN_ENEMY_SPAWN_TIME,this.MAX_ENEMY_SPAWN_TIME));
   }
   function stopEnemySpawn()
   {
      _global.clearTimeout(this.mSpawnEnemyTimer);
   }
   function hitPlayerEvent(event)
   {
      var _loc2_ = this.mGroup.getElementByID(event.id);
      this.mPlayer.takeDamage(_loc2_.getBulletDamage());
   }
   function maxDamageEvent(event)
   {
      var _loc2_ = this.mGroup.getElementByID(event.id);
      _loc2_.crash();
      if(_loc2_.toString() == "Enemy")
      {
         this.mTotalKills = this.mTotalKills + 1;
         this.mTotalEnemies = this.mTotalEnemies - 1;
         if(Enemy(_loc2_).getTarget() != null)
         {
            this.mTotalEnemiesAttacking = this.mTotalEnemiesAttacking - 1;
         }
         if(this.mTotalKills + this.mTotalEnemies >= this.MAX_KILLS)
         {
            this.mAllowEnemySpawn = false;
         }
         this.dispatchEvent({type:"updateKills",total:this.mTotalKills});
      }
   }
   function crashEvent(event)
   {
      var _loc3_ = this.mGroup.getElementByID(event.id);
      this.mGroup.removeElement(event.id);
      _loc3_.destroy();
      if(_loc3_.toString() == "Player")
      {
         this.gameOver();
      }
      else if(_loc3_.toString() == "Enemy")
      {
         _global.setTimeout(Delegate.create(this,this.gameWin),this.GAME_WIN_WAIT);
      }
   }
   function checkEnemyHits()
   {
      var _loc2_;
      _loc2_ = this.mEnemy;
      if(this.mPlayer.checkBulletHit(_loc2_.getHitClip()))
      {
         _loc2_.takeDamage(this.mPlayer.getBulletDamage());
      }
   }
   function updateEnemyTargets(newEnemyID)
   {
      var _loc2_;
      _loc2_ = this.mEnemy;
      var _loc5_;
      var _loc3_;
      var _loc4_;
      var _loc7_;
      var _loc6_;
      if(!_loc2_.isCrashing())
      {
         if(Math.random() > 0.4)
         {
            Enemy(_loc2_).setTarget(this.mPlayer);
         }
         else
         {
            _loc5_ = Enemy(_loc2_).getTargetBuilding();
            if(_loc5_ == null || _loc5_.isBurning())
            {
               _loc3_ = this.mBuildingManager.getIdealTarget();
               if(_loc3_ != null)
               {
                  Enemy(_loc2_).setBuildingTarget(_loc3_);
               }
               else
               {
                  _loc4_ = this.mPlayer.getPosition();
                  _loc7_ = _loc4_.x;
                  _loc6_ = _loc4_.y - this.ENEMY_FLY_RANGE;
                  Enemy(_loc2_).setTargetPosition(new flash.geom.Point(_loc7_,_loc6_));
               }
            }
         }
      }
   }
   function beginGame()
   {
      this.mInGame = true;
   }
   function mouseDownEvent(e)
   {
      if(this.mInGame && this.mWaterLevelClip._xscale > 0)
      {
         this.mPlayer.fire();
         this.mPlayerFiring = true;
      }
   }
   function mouseUpEvent(e)
   {
      if(this.mInGame)
      {
         this.mPlayer.ceaseFire();
         this.mPlayerFiring = false;
      }
   }
   function keyPressEvent()
   {
      if(Key.getCode() == 32)
      {
      }
   }
   function keyReleaseEvent()
   {
      if(Key.getCode() == 32)
      {
      }
   }
   function gameDone()
   {
      this.mInGame = false;
      this.mTotalEnemiesAttacking = 0;
      this.mTotalEnemies = 0;
      this.mPlayer.ceaseFire();
      this.mPlayerFiring = false;
      this.mTotalKills = 0;
      this.stopEnemySpawn();
   }
   function gameOver()
   {
      this.gameDone();
      this.dispatchEvent({type:"gameOver"});
   }
   function gameWin()
   {
      this.gameDone();
      this.dispatchEvent({type:"gameWin"});
   }
}
