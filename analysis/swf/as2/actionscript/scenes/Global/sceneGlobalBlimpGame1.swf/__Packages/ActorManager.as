class ActorManager
{
   var dispatchEvent;
   var mActorContainer;
   var mBaseScope;
   var mBuildingManager;
   var mCannonManager;
   var mCharacterDialog;
   var mContainer;
   var mEnemy;
   var mGroup;
   var mLifeLevel;
   var mMap;
   var mMineManager;
   var mPlayer;
   var mRockManager;
   var mSpawnEnemyTimer;
   var mWaterLevelClip;
   var mEnemyHits = 0;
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
   var mFinal = false;
   var mEnemyReachedPoint = 0;
   var mBeatFinalBoss = false;
   var PLAYER_MAX_VELOCITY = 6;
   var ENEMY_MAX_VELOCITY = 5;
   var PLAYER_ACCELERATION = 0.4;
   var ENEMY_ACCELERATION = 0.2;
   var PLAYER_MAX_DAMAGE = 50;
   var ENEMY_MAX_DAMAGE = 200;
   var PLAYER_ROTATION_RATE = 5;
   var ENEMY_ROTATION_RATE = 3.5;
   var PLAYER_BULLET_DAMAGE = 1;
   var ENEMY_BULLET_DAMAGE = 10;
   var ICE_CANNON_DAMAGE = 2;
   var MINE_DAMAGE = 10;
   var PLAYER_INIT_X = -240;
   var PLAYER_INIT_Y = 240;
   var EFFECTS_UPDATE_WAIT = 1;
   var MAX_KILLS = 5;
   var MIN_ENEMY_SPAWN_TIME = 3600;
   var MAX_ENEMY_SPAWN_TIME = 5000;
   var GAME_WIN_WAIT = 1000;
   var ENEMY_FLY_RANGE = 150;
   var WATER_USE_RATE = 0.8;
   var ROCK_DAMAGE = 25;
   function ActorManager(container)
   {
      utils.Logger.log("ActorManager :: init : " + container,utils.Logger.ALL);
      this.mContainer = container;
      this.mActorContainer = this.mContainer.createEmptyMovieClip("ActorContainer",this.mContainer.getNextHighestDepth());
      this.mActorContainer.onMouseDown = Delegate.create(this,this.mouseDownEvent);
      this.mActorContainer.onMouseUp = Delegate.create(this,this.mouseUpEvent);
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
      var _loc5_;
      var _loc4_;
      var _loc2_;
      if(this.mInGame)
      {
         this.mGroup.groupApply(0,"update",[cameraOffset]);
         if(this.mPlayer.mode == "bucket")
         {
            if(this.mPlayerFiring)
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
         }
         if(this.mMineManager != undefined && !this.mBeatFinalBoss)
         {
            if(this.mMineManager.getTotal() > 0)
            {
               this.mMineManager.checkHits(this.mPlayer);
               this.mMineManager.update(cameraOffset);
            }
         }
         if(this.mFinal)
         {
            this.mCannonManager.update(cameraOffset);
            this.mRockManager.update(cameraOffset,this.mPlayer.getClawPosition(cameraOffset));
            if(this.mRockManager.checkHits(this.mEnemy.getHitClip()))
            {
               this.mEnemy.takeDamage(this.ROCK_DAMAGE);
               _loc5_ = ["Your little blimp is tougher than I thought!","Give up! You won\'t succeed!","Throwing snowballs is bad manners!","Arggg why didn\'t I clean up that snow...","Why can\'t you just GIVE UP!?"];
               this.mEnemyHits = this.mEnemyHits + 1;
               if(this.mEnemy.damage < 1 && !this.mCharacterDialog.busy && Math.random() > 0.5 && this.mEnemyHits < _loc5_.length)
               {
                  _loc4_ = _loc5_[this.mEnemyHits];
                  this.mCharacterDialog.show(new entity.character.Look([1,"undefined",16506827,"0x0x664125","open","angry",1,"Tcumulos","Tcumulos","Tcumulos","Tcumulos",155,1,1,"Tcumulos"],true),_loc4_);
               }
            }
            _loc2_ = this.mEnemy.checkBulletHit(this.mPlayer.getHitClip());
            if(_loc2_ != null && _loc2_._alpha > 80)
            {
               if(this.mPlayer.takeDamage(this.ENEMY_BULLET_DAMAGE))
               {
                  this.knockBackPlayer(new flash.geom.Point(_loc2_._x,_loc2_._y),5);
                  _loc5_ = ["Wha ha ha ha!  All too easy!","You\'ve met your match, hero!","My victory is nearly complete!","Nothing can stop the power of Dr. Cumulo Nimbus!"];
                  if(!this.mCharacterDialog.busy && Math.random() > 0.75)
                  {
                     _loc4_ = utils.Utils.pickRandomElement(_loc5_);
                     this.mCharacterDialog.show(new entity.character.Look([1,"undefined",16506827,"0x0x664125","open","angry",1,"Tcumulos","Tcumulos","Tcumulos","Tcumulos",155,1,1,"Tcumulos"],true),_loc4_);
                  }
                  if(!this.mEasyMode)
                  {
                     this.dropRock(true);
                  }
               }
            }
            else
            {
               _loc2_ = this.mCannonManager.checkHits(this.mPlayer.getHitClip());
               if(_loc2_ != null && _loc2_._alpha > 80)
               {
                  if(this.mPlayer.takeDamage(this.ICE_CANNON_DAMAGE))
                  {
                     _loc5_ = ["I knew these ice cannons were a good investment.","Where are your flying skills now?","You\'re making this far too easy.","I was hoping for a challenge...too bad."];
                     if(!this.mCharacterDialog.busy && Math.random() > 0.75)
                     {
                        _loc4_ = utils.Utils.pickRandomElement(_loc5_);
                        this.mCharacterDialog.show(new entity.character.Look([1,"undefined",16506827,"0x0x664125","open","angry",1,"Tcumulos","Tcumulos","Tcumulos","Tcumulos",155,1,1,"Tcumulos"],true),_loc4_);
                     }
                     this.knockBackPlayer(new flash.geom.Point(_loc2_._x,_loc2_._y),5);
                     if(!this.mEasyMode)
                     {
                        this.dropRock(true);
                     }
                  }
               }
            }
         }
      }
   }
   function setWaterLevelUIClip(clip)
   {
      this.mWaterLevelClip = clip;
   }
   function setLifeLevelUIClip(clip)
   {
      this.mLifeLevel = clip;
   }
   function clear()
   {
      this.mGroup.applyToAll("destroy");
      this.mGroup.deleteAllElements();
      this.mTotalKills = 0;
      this.mTotalEnemies = 0;
      this.mPlayerFiring = false;
      this.mEnemyReachedPoint = 0;
   }
   function start()
   {
      trace("ActorManager :: start()");
      this.mPlayer = Player(this.add(new flash.geom.Point(this.PLAYER_INIT_X,this.PLAYER_INIT_Y),true));
      if(this.mFinal)
      {
         _global.setTimeout(Delegate.create(this,this.createFinalBoss),1750);
      }
      else
      {
         this.createEnemy();
      }
      this.mPlayer.setWaterLevelUIClip(this.mWaterLevelClip);
      this.mPlayer.setLifeLevelUIClip(this.mLifeLevel);
      this.beginGame();
   }
   function setEasyMode(turnOn)
   {
      this.mEasyMode = turnOn;
      if(this.mEasyMode)
      {
         this.ENEMY_MAX_DAMAGE = 100;
         this.MINE_DAMAGE = 5;
         this.ENEMY_BULLET_DAMAGE = 5;
         this.ICE_CANNON_DAMAGE = 0.5;
         this.WATER_USE_RATE = 0.1;
      }
      else
      {
         this.ENEMY_MAX_DAMAGE = 200;
         this.MINE_DAMAGE = 10;
         this.ENEMY_BULLET_DAMAGE = 10;
         this.ICE_CANNON_DAMAGE = 2;
         this.WATER_USE_RATE = 0.8;
      }
   }
   function setMineManager(manager)
   {
      this.mMineManager = manager;
      if(this.mMineManager != undefined)
      {
         this.mMineManager.addEventListener("MineExploded",Delegate.create(this,this.mineExplodedEvent));
      }
   }
   function setRockManager(manager)
   {
      this.mRockManager = manager;
   }
   function setCannonManager(manager)
   {
      this.mCannonManager = manager;
   }
   function setBuildingManager(manager)
   {
      this.mBuildingManager = manager;
   }
   function createFinalBoss()
   {
      this.hideUI();
      this.mPlayer.lock();
      var _loc3_ = new Array();
      var _loc2_ = this.add(new flash.geom.Point(734,-400),false);
      _loc3_.push(new flash.geom.Point(734,200));
      _loc3_.push(new flash.geom.Point(734,450));
      this.mMap.setCameraTarget(_loc2_.getClip());
      this.mEnemy = Zepplin(_loc2_);
      this.mEnemy.followWayPoints(_loc3_,false,true);
      this.mTotalEnemies = this.mTotalEnemies + 1;
      ZepplinBoss(this.mEnemy).setStormClip(this.mMineManager.getClip());
      return _loc2_.getID();
   }
   function createEnemy()
   {
      var _loc4_ = new Array();
      var _loc3_ = this.mBuildingManager.getBuildingLocations();
      _loc3_.sortOn("x",Array.NUMERIC);
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_.push(new flash.geom.Point(_loc3_[_loc2_].x,_loc3_[_loc2_].y - 200));
         _loc2_ = _loc2_ + 1;
      }
      _loc4_.push(new flash.geom.Point(Game.GAME_AREA_WIDTH + 150,200));
      _loc4_.unshift(new flash.geom.Point(_loc3_[0].x,_loc3_[0].y - 200));
      this.hideUI();
      this.mPlayer.lock();
      var _loc5_ = this.add(new flash.geom.Point(_loc3_[0].x,-300),false);
      this.mMap.setCameraTarget(_loc5_.getClip());
      this.mEnemy = Zepplin(_loc5_);
      this.mEnemy.followWayPoints(_loc4_,false,true);
      this.mTotalEnemies = this.mTotalEnemies + 1;
      return _loc5_.getID();
   }
   function add(pos, isPlayer)
   {
      var _loc2_;
      if(isPlayer)
      {
         _loc2_ = new Player(this.mActorContainer,pos,"blimp.swf");
         if(this.mFinal)
         {
            Player(_loc2_).mode = "claw";
         }
         _loc2_.setMaxVelocity(this.PLAYER_MAX_VELOCITY);
         _loc2_.setAcceleration(this.PLAYER_ACCELERATION);
         _loc2_.setMaxDamage(this.PLAYER_MAX_DAMAGE);
         _loc2_.setBulletDamage(this.PLAYER_BULLET_DAMAGE);
      }
      else
      {
         if(this.mFinal)
         {
            _loc2_ = new ZepplinBoss(this.mActorContainer,pos,"zepplin.swf");
         }
         else
         {
            _loc2_ = new Zepplin(this.mActorContainer,pos,"zepplin.swf");
         }
         _loc2_.setMaxVelocity(this.ENEMY_MAX_VELOCITY);
         _loc2_.setAcceleration(this.ENEMY_ACCELERATION);
         _loc2_.setMaxDamage(this.ENEMY_MAX_DAMAGE);
         _loc2_.setBulletDamage(this.ENEMY_BULLET_DAMAGE);
         _loc2_.addEventListener("HitPlayer",Delegate.create(this,this.hitPlayerEvent));
         _loc2_.addEventListener("ReachedTarget",Delegate.create(this,this.enemyReachedTarget));
         _loc2_.addEventListener("ReachedFinalWaypoint",Delegate.create(this,this.enemyReachedFinalWaypoint));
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
   function set map(map)
   {
      this.mMap = map;
   }
   function set baseScope(baseScope)
   {
      this.mBaseScope = baseScope;
   }
   function set final(isFinal)
   {
      this.mFinal = isFinal;
   }
   function enemyReachedTarget(event)
   {
      this.mEnemyReachedPoint = this.mEnemyReachedPoint + 1;
      this.dispatchEvent({type:"EnemyReachedPoint",point:this.mEnemyReachedPoint});
      if(this.mEnemyReachedPoint == 2 && !this.mFinal)
      {
         this.deployMines();
      }
      var _loc2_;
      if(!this.mFinal)
      {
         _loc2_ = this.mEnemy.getPosition();
         this.mEnemy.fireAtTarget(new flash.geom.Point(_loc2_.x,_loc2_.y + 200));
      }
      this.mEnemy.moveToNextWaypoint();
   }
   function enemyReachedFinalWaypoint(event)
   {
      if(!this.mFinal)
      {
         this.mBuildingManager.showDamage(true);
         this.unlockPlayer();
      }
      else
      {
         this.deployMines();
         _global.setTimeout(Delegate.create(this,this.unlockPlayer),3000);
      }
   }
   function showUI()
   {
      this.mWaterLevelClip._parent._visible = true;
      this.mLifeLevel._parent._visible = true;
   }
   function hideUI()
   {
      this.mWaterLevelClip._parent._visible = false;
      this.mLifeLevel._parent._visible = false;
   }
   function unlockPlayer()
   {
      this.showUI();
      this.mMap.setCameraTarget(this.mPlayer.getClip());
      this.mPlayer.unlock();
      if(this.mFinal)
      {
         ZepplinBoss(this.mEnemy).currentTarget = this.mPlayer.getClip();
         this.mCharacterDialog = new CharacterDialog(this.mLifeLevel._parent._parent,Map.EXTERNAL_ASSET_PREFIX + "dialog.swf");
         this.mCharacterDialog.show(new entity.character.Look(String(this.mBaseScope.char.avatar.getLook()).split(",")),"I should pick up the snowballs below and try to hit his blimp.");
      }
   }
   function updateEnemyTimer()
   {
      var _loc3_;
      if(this.mTotalEnemies < this.mMaxEnemies && this.mAllowEnemySpawn)
      {
      }
      this.updateEnemyTargets(_loc3_);
      this.mSpawnEnemyTimer = _global.setTimeout(Delegate.create(this,this.updateEnemyTimer),utils.Utils.getRandomNumber(this.MIN_ENEMY_SPAWN_TIME,this.MAX_ENEMY_SPAWN_TIME));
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
         if(Enemy(_loc2_).getTargetClip() != null)
         {
            this.mTotalEnemiesAttacking = this.mTotalEnemiesAttacking - 1;
         }
         if(this.mFinal)
         {
            this.mCannonManager.deactivate();
            this.mBeatFinalBoss = true;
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
            Enemy(_loc2_).setTargetClip(this.mPlayer.getClip());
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
                  Enemy(_loc2_).moveToTarget(new flash.geom.Point(_loc7_,_loc6_));
               }
            }
         }
      }
   }
   function beginGame()
   {
      this.mInGame = true;
   }
   function deployMines()
   {
      if(this.mMineManager != undefined)
      {
         this.mMineManager.startDeploy(this.mEnemy,this.mPlayer);
      }
   }
   function mouseDownEvent(e)
   {
      if(this.mInGame)
      {
         if(this.mFinal)
         {
            this.mPlayer.fire();
            if(this.mPlayer.getClip().hitTest(this.mRockManager.getClip()))
            {
               this.mPlayer.holdingRock = true;
               this.mRockManager.add();
            }
         }
         else if(this.mWaterLevelClip._xscale > 0)
         {
            this.mPlayer.fire();
            this.mPlayerFiring = true;
         }
      }
   }
   function mouseUpEvent(e)
   {
      if(this.mInGame)
      {
         if(this.mFinal)
         {
            this.dropRock();
         }
         else
         {
            this.mPlayer.ceaseFire();
            this.mPlayerFiring = false;
         }
      }
   }
   function dropRock(fromImpact)
   {
      this.mPlayer.holdingRock = false;
      this.mPlayer.ceaseFire();
      var _loc2_ = this.mPlayer.getVelocity();
      if(fromImpact)
      {
         _loc2_ = new flash.geom.Point(_loc2_.x * 0.5,_loc2_.y * 0.5);
      }
      this.mRockManager.drop(_loc2_);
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
      if(this.mFinal)
      {
         this.mCannonManager.activate();
      }
      this.gameDone();
      this.dispatchEvent({type:"gameOver"});
   }
   function gameWin()
   {
      this.gameDone();
      this.dispatchEvent({type:"gameWin"});
   }
   function mineExplodedEvent(event)
   {
      this.knockBackPlayer(event.position,event.force);
      this.mPlayer.takeDamage(this.MINE_DAMAGE);
      if(this.mFinal)
      {
         if(!this.mEasyMode)
         {
            this.dropRock(true);
         }
      }
   }
   function knockBackPlayer(origin, velocity)
   {
      var _loc2_ = this.mPlayer.getPosition();
      var _loc3_ = flash.geom.Point.distance(origin,_loc2_);
      var _loc5_ = (_loc2_.x - origin.x) / _loc3_;
      var _loc6_ = (_loc2_.y - origin.y) / _loc3_;
      this.mPlayer.setVelocity(_loc5_ * velocity,_loc6_ * velocity);
   }
   function bulletHitPlayer(bulletVelocity)
   {
      var _loc2_ = this.mPlayer.getVelocity();
      this.mPlayer.setVelocity(_loc2_.x + bulletVelocity.x / 10,_loc2_.y + bulletVelocity.y / 10);
   }
}
