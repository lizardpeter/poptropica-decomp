class ShipManager extends entity.EntityManager
{
   var _paused = false;
   var _accelerate = false;
   var _fire = false;
   var _fireDelay = 0;
   var _kills = 0;
   var _gameActive = true;
   var _lastGroupID = 0;
   var _bombDetonation = false;
   var _bossDeath = false;
   var _multiplier = 1;
   var _playerWeaponLevel = 1;
   var _maxPlayerWeaponLevel = 6;
   var _bossBonusItemGiven = false;
   var width = 0;
   var height = 0;
   function ShipManager(container, base) /*: 5 4 3 */
   {
      super(container, base);
      this._groupKills = new Object();
   }
   function getPlayer()
   {
      return this._player;
   }
   function createPlayer(x, y, rotation) /*: 9 8 7 6 */
   {
      this._player = new entity.PlayerShip(super.__get__container(), x, y, "playerShip");
      this.add(this._player);
      this._player.projectileContainer = this._fx.container;
      this._player.__set__rotation(rotation);
      this._player.health = 100;
      this._player.init();
      this._player.trailID = this._fx_trails.createTrail(this._player.__get__clip(), this._fx.COLOR_LIGHT_BLUE, 100, 100, 2, {_alpha: 0, time: 1, transition: "linear"}, "baseParticleBig");
      this._accelerate = true;
      this.__set__playerWeaponLevel(1);
      return this._player;
   }
   function add(ship)
   {
      super.add(ship);
      super.__get__eventManager().add(ship, ship.__get__id(), "Dead", Delegate.create(this, this.shipDestroyed));
   }
   function createEnemy(type, level, x, y, group, rotation, offset, direction, groupID) /*: 18 17 5 13 12 10 8 16 14 11 */
   {
      var _loc3_ = undefined;
      var _loc4_ = undefined;
      var _loc15_ = undefined;
      var _loc6_ = 0;
      var _loc7_ = 50;
      if(x != undefined && y != undefined)
      {
         _loc4_ = new flash.geom.Point(0, 0);
         _loc4_.x = x;
         _loc4_.y = y;
      }
      else if(direction == undefined)
      {
         _loc4_ = this.pickPositionOutsideBounds(25);
      }
      switch(type)
      {
         case "spiral":
            _loc3_ = new entity.Spiral(super.__get__container(), _loc4_.x, _loc4_.y, "spiral");
            _loc3_.level = level;
            _loc3_.health = 10 * level;
            _loc3_.value = 100 * level;
            <entity.Spiral>(_loc3_).offset = offset;
            if(rotation == undefined)
            {
               _loc3_.__set__rotation(this.getDirectionFromPosition(_loc4_.x, _loc4_.y));
            }
            else
            {
               _loc3_.__set__rotation(rotation);
            }
            _loc3_.lifespan = 300;
            _loc3_.limitedLifespan = true;
            _loc9_ = [6, 8, 9];
            _loc6_ = _loc9_[_loc3_.level - 1];
            _loc7_ = 50;
            break;
         case "snake":
            if(_loc4_ == undefined)
            {
               _loc4_ = this.pickPositionOutsideBounds(150 * level);
            }
            _loc3_ = new entity.Snake(super.__get__container(), _loc4_.x, _loc4_.y, "head" + level);
            super.__get__eventManager().add(_loc3_, _loc3_.__get__id(), "AddEntityToGroup", Delegate.create(this, this.addEntityToGroup));
            _loc3_.level = level;
            _loc3_.health = 32 * (level * 1.5);
            _loc3_.value = 500 * level;
            if(this._player.health < 100)
            {
               _loc3_.item = "health";
            }
            else if(Math.random() > 0.35)
            {
               _loc3_.item = "weaponUpgrade";
            }
            break;
         case "mole":
            if(_loc4_ == undefined)
            {
               _loc4_ = this.pickPositionOutsideBounds(25, direction);
            }
            _loc3_ = new entity.Mole(super.__get__container(), _loc4_.x, _loc4_.y, "mole");
            _loc3_.level = level;
            _loc3_.health = 10 * (level * 1.5);
            _loc3_.value = 50 * level;
            _loc3_.lifespan = 250;
            _loc3_.limitedLifespan = true;
            if(rotation == undefined)
            {
               _loc3_.__set__rotation(this.getDirectionFromPosition(_loc4_.x, _loc4_.y));
            }
            else
            {
               _loc3_.__set__rotation(rotation);
            }
            _loc6_ = 8;
            _loc7_ = 75;
            break;
         case "spider":
            _loc3_ = new entity.Spider(super.__get__container(), _loc4_.x, _loc4_.y, "spider");
            _loc3_.level = level;
            _loc3_.health = 50 * (level * 1.5);
            _loc3_.value = 250 * level;
            _loc3_.impactResistance = 2;
            _loc3_.impactDamage = 40;
            break;
         case "lizard":
            _loc3_ = new entity.Lizard(super.__get__container(), _loc4_.x, _loc4_.y, "lizard");
            _loc3_.__set__rotation(this.getDirectionFromPosition(_loc4_.x, _loc4_.y));
            _loc3_.level = level;
            if(Math.random() > 0.8)
            {
               _loc3_.item = "bomb";
            }
            else if(Math.random() > 0.65)
            {
               _loc3_.item = "weaponUpgrade";
            }
            else
            {
               _loc3_.item = "health";
            }
            _loc3_.health = 110 * (level * 1.5);
            _loc3_.value = 1500 * level;
            _loc3_.limitedRange = true;
            break;
         case "triclops":
            _loc3_ = new entity.TriclopsBoss(super.__get__container(), this.width * 0.5, -100, "triclops");
            <entity.Boss>(_loc3_).initHealth = _loc3_.health = 1300;
            break;
         case "oculous":
            _loc3_ = new entity.OculousBoss(super.__get__container(), this.width * 0.5, -100, "oculous");
            <entity.Boss>(_loc3_).initHealth = _loc3_.health = 1700;
            <entity.OculousBoss>(_loc3_).sceneWidth = this.width;
            <entity.OculousBoss>(_loc3_).sceneHeight = this.height;
            break;
         case "spynor":
            _loc3_ = new entity.SpynorBoss(super.__get__container(), this.width * 0.5, -100, "spynor");
            <entity.Boss>(_loc3_).initHealth = _loc3_.health = 500;
            <entity.SpynorBoss>(_loc3_).sceneWidth = this.width;
            <entity.SpynorBoss>(_loc3_).sceneHeight = this.height;
            if(!group)
            {
               <entity.SpynorBoss>(_loc3_).flipped = true;
            }
            _loc3_.level = 4;
            _loc6_ = 1;
            break;
         case "phasor":
            _loc3_ = new entity.PhasorBoss(super.__get__container(), this.width + 135, this.height * 0.5, "phasor");
            <entity.Boss>(_loc3_).initHealth = _loc3_.health = 2000;
            <entity.PhasorBoss>(_loc3_).sceneWidth = this.width;
            <entity.PhasorBoss>(_loc3_).sceneHeight = this.height;
            break;
      }
      this.add(_loc3_);
      _loc3_.projectileContainer = this._fx.container;
      _loc3_.target = this._player.mover;
      _loc3_.init();
      if(group)
      {
         this.createGroup(_loc3_, _loc6_, _loc7_);
      }
      else if(groupID != undefined)
      {
         _loc3_.groupID = groupID;
      }
      return _loc3_;
   }
   function update()
   {
      var _loc10_ = super.getAll();
      var _loc3_ = undefined;
      var _loc7_ = _loc10_.length;
      var _loc11_ = 100;
      var _loc6_ = 0;
      if(this._bombDetonation)
      {
         this._bombDetonation = false;
         _loc6_ = 100;
      }
      while(_loc7_-- > 0)
      {
         _loc3_ = _loc10_[_loc7_];
         _loc3_.update();
         if(_loc3_.type != "human")
         {
            if(<entity.EnemyShip>(_loc3_).limitedLifespan)
            {
               if(<entity.EnemyShip>(_loc3_).lifespan <= 0)
               {
                  this.remove(_loc3_);
                  continue;
               }
               else
               {
                  <entity.EnemyShip>(_loc3_).lifespan--;
               }
            }
            else if(<entity.EnemyShip>(_loc3_).limitedRange)
            {
               if(utils.Utils.outOfBounds(_loc3_.__get__x(), _loc3_.__get__y(), this.width, this.height, _loc11_))
               {
                  this.remove(_loc3_);
                  continue;
               }
            }
            if(_loc6_ > 0)
            {
               this.shipHit(_loc3_, _loc6_);
            }
            if(this._gameActive)
            {
               if(this.checkHits(this._player, _loc3_))
               {
                  if(!this.shipHit(this._player, _loc3_.impactDamage, true))
                  {
                     this.shipHit(_loc3_, this._player.impactDamage, true);
                  }
               }
            }
         }
         else
         {
            _loc4_ = this.itemManager.checkHits(_loc3_);
            if(_loc4_ != null)
            {
               if(_loc4_ == "health")
               {
                  <entity.PlayerShip>(this._player).restoreHealth();
               }
               else if(_loc4_ == "weaponUpgrade")
               {
                  this.upgradePlayerWeapons();
               }
               else if(_loc4_ == "bomb")
               {
                  this.detonateBomb();
               }
               else if(_loc4_ == "spreadShot")
               {
                  <entity.PlayerShip>(this._player).__set__spreadShot(true);
               }
               else if(_loc4_ == "scoreBonus")
               {
                  this.dispatchEvent({type: "GotMultiplierUpgrade"});
               }
            }
         }
         if(this._gameActive && _loc3_.weaponsActive)
         {
            this.weaponManager.activateWeapon(_loc3_);
         }
         _loc5_ = this.weaponManager.checkHits(_loc3_, _loc3_.preciseHitTest);
         if(_loc5_ != null)
         {
            this.shipHit(_loc3_, _loc5_.damage);
            if(_loc5_.type == "rock")
            {
               this._fx.createParticleBurst(_loc3_.__get__x(), _loc3_.__get__y(), 10, "baseParticleBig", 11769697, {gravity: 1}, 5);
               this._fx.createParticleBurst(_loc3_.__get__x(), _loc3_.__get__y(), 10, "baseParticleBig", 6378296, {gravity: 1}, 5);
            }
         }
      }
   }
   function remove(entity) /*: 6 3 */
   {
      super.__get__eventManager().removeAll(entity, entity.__get__id());
      this.dispatchEvent({type: "ShipRemoved", shipType: <entity.Ship>(entity).type});
      super.remove(entity);
   }
   function detonateBomb() /*: 3 */
   {
      this._bombDetonation = true;
      this.dispatchEvent({type: "BombBlast"});
   }
   function createGroup(leader, groupSize, space)
   {
      var _loc11_ = Math.round(Math.sin(leader.__get__rotation() * 0.017453292519943295));
      var _loc10_ = Math.round(Math.cos(leader.__get__rotation() * 0.017453292519943295) * -1);
      var _loc8_ = space * _loc11_;
      var _loc7_ = space * _loc10_;
      var _loc5_ = 0.75;
      var _loc6_ = this._lastGroupID++;
      var _loc4_ = undefined;
      leader.groupID = _loc6_;
      if(this._groupKills[leader.type] == undefined)
      {
         this._groupKills[leader.type] = new Object();
      }
      this._groupKills[leader.type]["group" + _loc6_] = groupSize + 1;
      for(var _loc3_ = 0; _loc3_ < groupSize; _loc3_++)
      {
         _loc4_ = this.createEnemy(leader.type, leader.level, leader.__get__x() - _loc8_ * (_loc3_ + 1), leader.__get__y() - _loc7_ * (_loc3_ + 1), false, leader.__get__rotation(), _loc5_, undefined, _loc6_);
         _loc5_ += 0.75;
         if(_loc4_.type == "spynor")
         {
            <entity.SpynorBoss>(_loc4_).brother = <entity.SpynorBoss>(leader);
            <entity.SpynorBoss>(leader).brother = <entity.SpynorBoss>(_loc4_);
         }
      }
   }
   function getDirectionFromPosition(x, y) /*: 5 4 3 */
   {
      var _loc2_ = undefined;
      if(x > this.width)
      {
         _loc2_ = -90;
      }
      else if(x < 0)
      {
         _loc2_ = 90;
      }
      else if(y > this.height)
      {
         _loc2_ = 0;
      }
      else if(y < 0)
      {
         _loc2_ = 180;
      }
      return _loc2_;
   }
   function addEntityToGroup(event)
   {
      this.add(event.entity);
   }
   function shipHit(ship, damage, shipImpact) /*: 8 2 6 7 */
   {
      if(ship.takeDamage(damage, shipImpact))
      {
         ship.die();
         return true;
      }
      else if(ship.type == "human" && !ship.__get__invulnerable())
      {
         ship.__set__invulnerable(true);
         this.dispatchEvent({type: "PlayerHit", health: ship.health});
         this.downgradePlayerWeapons();
      }
      else if(<entity.EnemyShip>(ship).boss)
      {
         this.dispatchEvent({type: "BossHit", condition: <entity.Boss>(ship).__get__condition()});
         if(<entity.Boss>(ship).__get__condition() < 0.5 && !this._bossBonusItemGiven && <entity.Boss>(ship).__get__condition() > 0.1)
         {
            if(this._playerWeaponLevel < 3)
            {
               this._bossBonusItemGiven = true;
               this.itemManager.create("weaponUpgrade", 5, 5);
            }
            if(this._player.health < 100)
            {
               this._bossBonusItemGiven = true;
               this.itemManager.create("health", this.width * 0.95, this.height * 0.95);
            }
         }
      }
      return false;
   }
   function shipDestroyed(event) /*: 7 6 */
   {
      var _loc3_ = <entity.Ship>(super.getByID(event.id));
      if(_loc3_.type == "human")
      {
         this._fx.createParticleBurst(_loc3_.__get__x(), _loc3_.__get__y(), 5, "baseParticleBig", 10066329, {gravity: 0}, 20);
         this._fx.createParticleBurst(_loc3_.__get__x(), _loc3_.__get__y(), 10, "baseParticleBig", this._playerWeaponColor, {gravity: 0}, 10);
         this._fx.createParticleBurst(_loc3_.__get__x(), _loc3_.__get__y(), 20, "baseParticleBig", 16776960, {gravity: 0}, 5);
         this.createExplosion(4, _loc3_.__get__x(), _loc3_.__get__y());
      }
      else
      {
         this._fx.createParticleBurst(_loc3_.__get__x(), _loc3_.__get__y(), 10, "baseParticleBig", this._playerWeaponColor, {gravity: 0}, 5);
         this.createExplosion(<entity.EnemyShip>(_loc3_).level, _loc3_.__get__x(), _loc3_.__get__y());
      }
      if(_loc3_.type == "human")
      {
         this.gameOver();
      }
      else
      {
         if(<entity.EnemyShip>(_loc3_).groupID != undefined)
         {
            this._groupKills[_loc3_.type]["group" + <entity.EnemyShip>(_loc3_).groupID]--;
            if(this._groupKills[_loc3_.type]["group" + <entity.EnemyShip>(_loc3_).groupID] <= 0)
            {
               delete this._groupKills[_loc3_.type]["group" + <entity.EnemyShip>(_loc3_).groupID];
               if(this._player.health < 60)
               {
                  this.itemManager.create("health", _loc3_.__get__x(), _loc3_.__get__y());
               }
               else if(this._playerWeaponLevel < 3)
               {
                  if(this._player.__get__spreadShot())
                  {
                     this.itemManager.create("weaponUpgrade", _loc3_.__get__x(), _loc3_.__get__y());
                  }
                  else
                  {
                     this.itemManager.create(utils.Utils.pickRandomElement(["spreadShot", "weaponUpgrade"]), _loc3_.__get__x(), _loc3_.__get__y());
                  }
               }
               else if(Math.random() > 0.75)
               {
                  this.itemManager.create(utils.Utils.pickRandomElement(["scoreBonus", "health", "spreadShot", "bomb", "weaponUpgrade"]), _loc3_.__get__x(), _loc3_.__get__y());
               }
               else
               {
                  this.itemManager.create(utils.Utils.pickRandomElement(["scoreBonus", "health", "spreadShot", "health", "weaponUpgrade"]), _loc3_.__get__x(), _loc3_.__get__y());
               }
            }
         }
         else if(<entity.EnemyShip>(_loc3_).item && this.itemManager.__get__total() < 2)
         {
            this.itemManager.create(<entity.EnemyShip>(_loc3_).item, _loc3_.__get__x(), _loc3_.__get__y());
         }
         else if(Math.random() > 0.8 && this.itemManager.__get__total() < 2)
         {
            this.itemManager.create(utils.Utils.pickRandomElement(["scoreBonus", "health", "spreadShot", "weaponUpgrade"]), _loc3_.__get__x(), _loc3_.__get__y());
         }
         if(!<entity.EnemyShip>(_loc3_).boss)
         {
            this.incrementKills(<entity.EnemyShip>(_loc3_).value, _loc3_.type, false);
         }
      }
      if(<entity.EnemyShip>(_loc3_).boss)
      {
         this._bossDeath = true;
         if(_loc3_.type != "phasor")
         {
            if(this._player.health < 80)
            {
               this.itemManager.create("health", _loc3_.__get__x(), _loc3_.__get__y());
            }
            else if(this._playerWeaponLevel < 4)
            {
               this.itemManager.create("weaponUpgrade", _loc3_.__get__x(), _loc3_.__get__y());
            }
         }
         this.dispatchEvent({type: "BombBlast"});
         this.createBossExplosion(<entity.Boss>(_loc3_));
      }
      else
      {
         this.remove(_loc3_);
      }
   }
   function createExplosion(level, x, y) /*: 14 11 13 12 */
   {
      var _loc3_ = this._fx.__get__container().getNextHighestDepth();
      var _loc2_ = this._fx.__get__container().attachMovie("explosion" + level, "explosion" + _loc3_, _loc3_);
      _loc2_._x = x;
      _loc2_._y = y;
      _loc2_._xscale = 0;
      _loc2_._yscale = 0;
      caurina.transitions.Tweener.addTween(_loc2_, {time: 0.75, transition: "easeOutElastic", _xscale: 100, _yscale: 100});
      caurina.transitions.Tweener.addTween(_loc2_, {delay: 0, time: 0.5, transition: "linear", _alpha: 0, onComplete: Delegate.create(this, this.removeClip, _loc2_)});
   }
   function createBossExplosion(ship) /*: 9 4 */
   {
      if(ship.explosionMagnitude <= 0)
      {
         this.remove(ship);
         this.incrementKills(ship.value, ship.type, true);
         if(ship.type == "phasor")
         {
            if(ship.explosionMagnitude % 10 == 0)
            {
               this.dispatchEvent({type: "BombBlast"});
            }
         }
         if(super.__get__total() == 0)
         {
            this._bossDeath = false;
            this._bossBonusItemGiven = false;
         }
      }
      else
      {
         _loc6_ = utils.Utils.getRandomNumber(ship.__get__x() - ship.__get__clip()._width * 0.5, ship.__get__x() + ship.__get__clip()._width * 0.5);
         _loc5_ = utils.Utils.getRandomNumber(ship.__get__y() - ship.__get__clip()._height * 0.5, ship.__get__y() + ship.__get__clip()._height * 0.5);
         this._fx.createParticleBurst(_loc6_, _loc5_, 10, "baseParticleBig", utils.Utils.pickRandomElement([16763904, 16737792, 11534336]), {gravity: 0}, 5);
         this.createExplosion(utils.Utils.pickRandomNumber([1, 2, 3, 4]), _loc6_, _loc5_);
         ship.explosionMagnitude--;
         _global.setTimeout(Delegate.create(this, this.createBossExplosion, ship), 100);
      }
   }
   function gameOver() /*: 4 */
   {
      this._gameActive = false;
      this._fx_trails.removeTrail(this._player.trailID);
      this.dispatchEvent({type: "PlayerHit", health: 0});
      this.dispatchEvent({type: "GameOver"});
      this._player = null;
   }
   function pressEvent()
   {
      this._player.weaponsActive = true;
   }
   function releaseEvent()
   {
      this._player.weaponsActive = false;
   }
   function getEnemyTypeTotal(type)
   {
      var _loc2_ = super.getElementsWithPropertyValue("type", type);
      return _loc2_.length;
   }
   function checkHits(player, enemy)
   {
      if(!<entity.EnemyShip>(enemy).dieing)
      {
         if(enemy.preciseHitTest)
         {
            if(CollisionDetection.checkForCollision(player.__get__hit(), enemy.__get__hit()))
            {
               return true;
            }
         }
         else if(player.__get__hit().hitTest(enemy.__get__hit()))
         {
            return true;
         }
      }
      return false;
   }
   function incrementKills(value, type, boss) /*: 7 3 2 6 */
   {
      this._kills++;
      this.dispatchEvent({type: "Kill", kills: this._kills, value: value, enemyType: type, boss: boss});
   }
   function pickPositionOutsideBounds(distance, direction)
   {
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      var _loc2_ = distance;
      if(direction == undefined)
      {
         direction = utils.Utils.pickRandomElement(["top", "bottom", "left", "right"]);
      }
      switch(direction)
      {
         case "top":
            _loc4_ = utils.Utils.getRandomNumber(_loc2_, this.width - _loc2_);
            _loc3_ = -distance;
            break;
         case "bottom":
            _loc4_ = utils.Utils.getRandomNumber(_loc2_, this.width - _loc2_);
            _loc3_ = this.height + distance;
            break;
         case "left":
            _loc4_ = -distance;
            _loc3_ = utils.Utils.getRandomNumber(_loc2_, this.height - _loc2_);
            break;
         case "right":
            _loc4_ = this.width + distance;
            _loc3_ = utils.Utils.getRandomNumber(_loc2_, this.height - _loc2_);
            break;
      }
      return new flash.geom.Point(_loc4_, _loc3_);
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function upgradePlayerWeapons()
   {
      if(this._playerWeaponLevel < this._maxPlayerWeaponLevel)
      {
         this._player.__set__spreadShot(false);
         this.__set__playerWeaponLevel(this._playerWeaponLevel + 1);
      }
   }
   function downgradePlayerWeapons()
   {
      this._player.__set__spreadShot(false);
      if(this._playerWeaponLevel > 1)
      {
         this.__set__playerWeaponLevel(this._playerWeaponLevel - 1);
      }
   }
   function set multiplier(multiplier)
   {
      this._multiplier = multiplier;
   }
   function get totalEnemies()
   {
      return super.__get__entities().getTotalGroupElements(0) - 1;
   }
   function set playerWeaponLevel(playerWeaponLevel)
   {
      this._playerWeaponLevel = playerWeaponLevel;
      this.weaponManager.setWeaponsLevel(this._player.__get__weapons(), this._playerWeaponLevel);
      var _loc2_ = this._player.__get__weapons().getElementByID(0, 0);
      this._playerWeaponColor = _loc2_.color;
      var _loc3_ = this._fx_trails.getEffect(this._player.trailID, this._fx_trails.GROUP_TRAILS);
      _loc3_.color = this._playerWeaponColor;
   }
}
