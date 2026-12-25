class PlaneManager
{
   var MAX_PARACHUTE_Y;
   var camera;
   var dispatchEvent;
   var mGroup;
   var mParachutes;
   var mPlaneContainer;
   var mPlayer;
   var mPyroContainer;
   var mScope;
   var mSpawnEnemyTimer;
   var mPlayerFiring = false;
   var mTotalEnemies = 0;
   var mMaxEnemies = 3;
   var mMaxEnemiesAttacking = 2;
   var mTotalEnemiesAttacking = 0;
   var mEffectsUpdateCounter = 0;
   var mTotalKills = 0;
   var mInGame = false;
   var mAllowEnemySpawn = false;
   var PLAYER_MAX_VELOCITY = 14;
   var ENEMY_MAX_VELOCITY = 13;
   var PLAYER_ACCELERATION = 0.45;
   var ENEMY_ACCELERATION = 0.35;
   var PLAYER_MAX_DAMAGE = 375;
   var BARON_MAX_DAMAGE = 275;
   var ENEMY_MAX_DAMAGE = 100;
   var PLAYER_ROTATION_RATE = 2.5;
   var ENEMY_ROTATION_RATE = 2;
   var PLAYER_BULLET_DAMAGE = 4;
   var ENEMY_BULLET_DAMAGE = 1;
   var PLAYER_INIT_X = -100;
   var PLAYER_INIT_Y = 240;
   var EFFECTS_UPDATE_WAIT = 1;
   var MAX_KILLS = 5;
   var MIN_ENEMY_SPAWN_TIME = 2500;
   var MAX_ENEMY_SPAWN_TIME = 5000;
   var RED_BARON_WAIT = 4000;
   var GAME_WIN_WAIT = 5000;
   var ENEMY_FLY_RANGE = 150;
   function PlaneManager(scope)
   {
      utils.Logger.log("PlaneManager :: init : " + scope,utils.Logger.ALL);
      this.mScope = scope;
      this.mPlaneContainer = this.mScope.createEmptyMovieClip("PlaneContainer",this.mScope.getNextHighestDepth());
      this.mPyroContainer = this.mScope.createEmptyMovieClip("PyroContainer",this.mScope.getNextHighestDepth());
      Pyro.init(this.mPyroContainer);
      this.mGroup = new GroupManager();
      mx.events.EventDispatcher.initialize(this);
      this.mParachutes = new Array();
      this.MAX_PARACHUTE_Y = AirChase.GAME_AREA_HEIGHT;
   }
   function destroy()
   {
      this.mParachutes = null;
      var _loc4_ = this.mGroup.getAllElements();
      var _loc2_;
      var _loc3_ = 0;
      while(_loc3_ < _loc4_.length)
      {
         _loc2_ = _loc4_[_loc3_];
         _loc2_.removeEventListener("HitPlayer",this.hitPlayerEvent);
         _loc2_.removeEventListener("BombHitPlayer",this.bombHitPlayerEvent);
         _loc2_.removeEventListener("BailOut",this.bailOutEvent);
         _loc2_.removeEventListener("MaxDamage",this.maxDamageEvent);
         _loc2_.removeEventListener("Crash",this.crashEvent);
         _loc3_ = _loc3_ + 1;
      }
      this.mGroup.applyToAll("destroy");
      this.mPlaneContainer.removeMovieClip();
      this.mPyroContainer.removeMovieClip();
      delete this.mPlaneContainer;
      delete this.mPyroContainer;
      this.mGroup.deleteAllElements();
      delete this.mPlaneContainer.onMouseDown;
      delete this.mPlaneContainer.onMouseUp;
      this.mPlaneContainer = null;
   }
   function update(cameraOffset)
   {
      if(this.mInGame)
      {
         this.mGroup.groupApply(0,"update");
         if(this.mEffectsUpdateCounter == this.EFFECTS_UPDATE_WAIT)
         {
            this.mEffectsUpdateCounter = 0;
            Pyro.updateTrails(cameraOffset.x - com.poptropica.models.PopModelConst.gameplayX,cameraOffset.y - com.poptropica.models.PopModelConst.gameplayY);
         }
         else
         {
            this.mEffectsUpdateCounter++;
         }
         Pyro.updateSmallExplosions();
         Pyro.updateExplosions();
         if(this.mPlayerFiring)
         {
            this.checkEnemyHits();
         }
         this.updateParachutes();
      }
   }
   function clear()
   {
      this.mGroup.applyToAll("destroy");
      this.mPlaneContainer.removeMovieClip();
      this.mPyroContainer.removeMovieClip();
      this.mGroup.deleteAllElements();
      this.mPlaneContainer = this.mScope.createEmptyMovieClip("PlaneContainer",this.mScope.getNextHighestDepth());
      this.mPyroContainer = this.mScope.createEmptyMovieClip("PyroContainer",this.mScope.getNextHighestDepth());
      Pyro.init(this.mPyroContainer);
      this.mParachutes = new Array();
   }
   function start()
   {
      this.mPlayer = this.add(new flash.geom.Point(this.PLAYER_INIT_X,this.PLAYER_INIT_Y),true);
      this.beginGame();
      this.mPlayer.setRotation(90);
      this.mAllowEnemySpawn = true;
      this.createEnemy(true);
      this.spawnEnemyTimer();
   }
   function createEnemy(isRedBaron)
   {
      var _loc2_ = this.add(new flash.geom.Point(utils.Utils.pickRandomNumber([-100,AirChase.GAME_AREA_WIDTH + 100]),utils.Utils.pickRandomNumber([-100,AirChase.GAME_AREA_HEIGHT + 100])),false,isRedBaron);
      this.mTotalEnemies++;
      return _loc2_.getID();
   }
   function add(pos, isPlayer, isRedBaron)
   {
      var _loc2_;
      if(isPlayer)
      {
         _loc2_ = new PlayerPlane(this.mPlaneContainer,"plane",pos);
         _loc2_.setMaxVelocity(this.PLAYER_MAX_VELOCITY);
         _loc2_.setAcceleration(this.PLAYER_ACCELERATION);
         _loc2_.setMaxDamage(this.PLAYER_MAX_DAMAGE);
         _loc2_.setBulletDamage(this.PLAYER_BULLET_DAMAGE);
         _loc2_.setRotationRate(this.PLAYER_ROTATION_RATE);
      }
      else
      {
         if(isRedBaron)
         {
            _loc2_ = new RedBaron(this.mPlaneContainer,"redBaronPlane",pos);
            _loc2_.setMaxVelocity(this.ENEMY_MAX_VELOCITY);
            _loc2_.setAcceleration(this.PLAYER_ACCELERATION);
            _loc2_.setMaxDamage(this.ENEMY_MAX_DAMAGE);
            _loc2_.setBulletDamage(this.ENEMY_BULLET_DAMAGE);
            _loc2_.setRotationRate(this.ENEMY_ROTATION_RATE);
            EnemyPlane(_loc2_).setBombContainer(this.mPyroContainer);
         }
         else
         {
            _loc2_ = new EnemyPlane(this.mPlaneContainer,"enemyPlane",pos);
            _loc2_.setMaxVelocity(this.ENEMY_MAX_VELOCITY);
            _loc2_.setAcceleration(this.ENEMY_ACCELERATION);
            _loc2_.setMaxDamage(this.ENEMY_MAX_DAMAGE);
            _loc2_.setBulletDamage(this.ENEMY_BULLET_DAMAGE);
            _loc2_.setRotationRate(this.ENEMY_ROTATION_RATE);
         }
         _loc2_.addEventListener("HitPlayer",Delegate.create(this,this.hitPlayerEvent));
         _loc2_.addEventListener("BombHitPlayer",Delegate.create(this,this.bombHitPlayerEvent));
         _loc2_.addEventListener("BailOut",Delegate.create(this,this.bailOutEvent));
         _loc2_.setTarget(this.mPlayer.getClip());
      }
      _loc2_.addEventListener("MaxDamage",Delegate.create(this,this.maxDamageEvent));
      _loc2_.addEventListener("Crash",Delegate.create(this,this.crashEvent));
      _loc2_.setID(this.mGroup.addElement(_loc2_));
      _loc2_.camera = this.camera;
      return _loc2_;
   }
   function getClip()
   {
      return this.mPlaneContainer;
   }
   function getPlayer()
   {
      return this.mPlayer;
   }
   function spawnEnemyTimer()
   {
      var _loc3_;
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
   function bombHitPlayerEvent(event)
   {
      var _loc2_ = this.mGroup.getElementByID(event.id);
      this.mPlayer.takeDamage(_loc2_.getBombDamage());
   }
   function addParachute(x, y, asset)
   {
      var _loc3_ = this.mPlaneContainer.getNextHighestDepth();
      var _loc2_ = this.mPlaneContainer.attachMovie(asset,"parachute" + _loc3_,_loc3_,{_x:x,_y:y});
      _loc2_.yVel = utils.Utils.getRandomNumber(1,2);
      _loc2_.period = utils.Utils.getRandomNumber(1,6);
      this.mParachutes.push(_loc2_);
   }
   function updateParachutes()
   {
      var _loc2_;
      var _loc4_;
      var _loc3_ = 0;
      while(_loc3_ < this.mParachutes.length)
      {
         _loc2_ = this.mParachutes[_loc3_];
         _loc2_._y += _loc2_.yVel;
         _loc2_.period += 0.025;
         _loc2_._x += Math.sin(_loc2_.period) * 2;
         _loc4_ = _loc2_.prevX - _loc2_._x;
         _loc2_._rotation += _loc4_ * 0.2;
         _loc2_.prevX = _loc2_._x;
         if(_loc2_._y > this.MAX_PARACHUTE_Y)
         {
            this.mParachutes.splice(_loc3_,1);
            _loc2_.removeMovieClip();
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function bailOutEvent(event)
   {
      this.addParachute(event.x,event.y,event.asset);
   }
   function maxDamageEvent(event)
   {
      var _loc2_ = this.mGroup.getElementByID(event.id);
      _loc2_.crash();
      if(_loc2_.toString() == "EnemyPlane")
      {
         this.mTotalKills++;
         this.mTotalEnemies--;
         if(EnemyPlane(_loc2_).getTarget() != null)
         {
            this.mTotalEnemiesAttacking--;
         }
         trace("mTotalEnemies : " + this.mTotalEnemies);
         if(this.mTotalKills + this.mTotalEnemies >= this.MAX_KILLS)
         {
            this.mAllowEnemySpawn = false;
            if(this.mTotalEnemies == 0)
            {
               this.createEnemy(true);
            }
         }
         this.dispatchEvent({type:"updateKills",total:this.mTotalKills});
      }
   }
   function crashEvent(event)
   {
      var _loc3_ = this.mGroup.getElementByID(event.id);
      this.mGroup.removeElement(event.id);
      _loc3_.destroy();
      if(_loc3_.toString() == "PlayerPlane")
      {
         this.gameOver();
      }
      else if(RedBaron(_loc3_).isRedBaron())
      {
         _global.setTimeout(Delegate.create(this,this.gameWin),this.GAME_WIN_WAIT);
      }
   }
   function checkEnemyHits()
   {
      var _loc4_ = this.mGroup.getAllElements();
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_.length)
      {
         _loc3_ = _loc4_[_loc2_];
         if(_loc3_.toString() == "EnemyPlane")
         {
            if(this.mPlayer.checkBulletHit(_loc3_.getHitClip()))
            {
               _loc3_.takeDamage(this.mPlayer.getBulletDamage());
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function updateEnemyTargets(newEnemyID)
   {
      var _loc7_ = this.mGroup.getAllElements();
      var _loc2_;
      var _loc3_ = 0;
      var _loc4_;
      var _loc6_;
      var _loc5_;
      while(_loc3_ < _loc7_.length)
      {
         _loc2_ = _loc7_[_loc3_];
         if(!_loc2_.isCrashing() && _loc2_.toString() == "EnemyPlane" && newEnemyID != _loc2_.getID())
         {
            if(utils.Utils.pickRandomNumber([0,1,1,1]) == 1 && this.mTotalEnemiesAttacking < this.mMaxEnemiesAttacking)
            {
               this.mTotalEnemiesAttacking++;
               EnemyPlane(_loc2_).setTarget(this.mPlayer.getClip());
            }
            else
            {
               this.mTotalEnemiesAttacking--;
               _loc4_ = this.mPlayer.getPosition();
               _loc6_ = _loc4_.x;
               _loc5_ = _loc4_.y - this.ENEMY_FLY_RANGE;
               EnemyPlane(_loc2_).setTargetPosition(new flash.geom.Point(_loc6_,_loc5_));
            }
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function beginGame()
   {
      this.mInGame = true;
   }
   function mouseDownEvent(e)
   {
      if(this.mInGame)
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
         this.mPlayer.startAfterburner();
      }
   }
   function keyReleaseEvent()
   {
      if(Key.getCode() == 32)
      {
         this.mPlayer.stopAfterburner();
      }
   }
   function gameDone()
   {
      this.mInGame = false;
      this.mTotalEnemiesAttacking = 0;
      this.mTotalEnemies = 0;
      this.mPlayer.ceaseFire();
      this.mPlayer.stopAfterburner();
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
