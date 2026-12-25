class ShipManager
{
   static var mCannonBalls = new Array();
   static var mPaused = false;
   static var mPlayerInAutoPilot = false;
   static var mCrawfishVulnerable = false;
   static var mNPCSpawnTimer = -1;
   static var mNPCUpdateTimer = -1;
   static var mPlayerShipLevel = 0;
   static var NPC_ENCOUNTER_FREQUENCY = 10000;
   static var NPC_UPDATE_FREQUENCY = 1000;
   static var PLAYER_MOVE_DELAY = 160;
   static var MAXIMUM_ENEMY_DISTANCE = 1000;
   static var mPirateNames = ["La Chuck", "Blue Beard", "Black Beard", "Thomas", "James", "Henry", "William", "Red Beard", "Horatio", "Hook", "Jack", "Lothar", "Hans", "Grey Beard", "Guybrash", "Pugwash", "Cervantes", "Nathaniel", "Long John", "Red", "Henry", "Jean-Luc", "Davy Jones"];
   static var mMonsterNames = ["Cthulhu", "Jaws", "Moby Dick", "Sammy"];
   static var mAdjectives = ["Angry", "Spiteful", "Terrible", "Mad", "Horrible", "Fearful", "Abominable", "Foul", "Despicable", "Repugnant", "Horrid", "Happy", "Sad", "Vengeful", "Spiteful", "Irritable", "Brave", "Silver", "Wrathful", "Wretched", "Obnoxious", "Odious", "Ferocious"];
   static var mActiveBooty = new Array();
   static var mCrawfishState = "IDLE";
   static var mBlockPlayerFire = false;
   static var mUpdatePlayerVelocity = false;
   static var mHazardZone = false;
   static var mCrawfishDeathSequence = false;
   function ShipManager()
   {
   }
   static function init(waveContainer, mapContainer, playerContainer, shipContainer, aboveShipContainer) /*: 6 2 1 4 3 5 */
   {
      ShipManager.mShipTypes = BattleMap.TRADE_DATA.shipTypes;
      ShipManager.mWaveContainer = waveContainer;
      ShipManager.mMapContainer = mapContainer;
      ShipManager.mPlayerContainer = playerContainer;
      ShipManager.mShipContainer = shipContainer;
      ShipManager.mAboveShipContainer = aboveShipContainer;
      ShipManager.mGroup = new GroupManager();
      mx.events.EventDispatcher.initialize(ShipManager);
   }
   static function start()
   {
      ShipManager.createWaves();
      ShipManager.spawnNPC();
      ShipManager.updateNPCs();
   }
   static function pause(pauseNow)
   {
      if(pauseNow == undefined)
      {
         pauseNow = true;
      }
      ShipManager.mPaused = pauseNow;
      if(ShipManager.mPaused)
      {
         if(ShipManager.mNPCSpawnTimer != -1)
         {
            _global.clearTimeout(ShipManager.mNPCSpawnTimer);
            ShipManager.mNPCSpawnTimer = null;
         }
         if(ShipManager.mNPCUpdateTimer != -1)
         {
            _global.clearTimeout(ShipManager.mNPCUpdateTimer);
            ShipManager.mNPCUpdateTimer = null;
         }
      }
      else
      {
         if(ShipManager.mNPCSpawnTimer == null)
         {
            ShipManager.spawnNPC();
         }
         if(ShipManager.mNPCUpdateTimer == null)
         {
            ShipManager.updateNPCs();
         }
      }
   }
   static function showDebug()
   {
      var _loc1_ = undefined;
      var _loc2_ = ShipManager.mPlayerShipLevel;
      var _loc3_ = ShipManager.mPlayerShipLevel;
      if(_loc2_ > 2)
      {
         _loc2_ = 2;
      }
      var _loc6_ = (3 - _loc2_) * (ShipManager.mPlayerShip.getTotalAttacking() + 1);
      var _loc8_ = (10 - _loc3_) * (ShipManager.mPlayerShip.getTotalAttacking() + 1);
      var _loc9_ = (3 - _loc2_) * (ShipManager.mPlayerShip.getTotalAttacking() * 6 + 1);
      var _loc7_ = (20 - _loc3_) * (ShipManager.mPlayerShip.getTotalAttacking() * 6 + 1);
      var _loc5_ = _loc8_;
      var _loc4_ = _loc7_;
      if(ShipManager.mZone.name == BattleMap.ZONE_MONSTER.name)
      {
         _loc4_ = _loc9_;
      }
      else if(ShipManager.mZone.name == BattleMap.ZONE_LAWLESS.name)
      {
         _loc5_ = _loc6_;
      }
      _loc1_ = "Current Zone : " + ShipManager.mZone.name + "\n";
      _loc1_ += "Ship level : " + ShipManager.mPlayerShipLevel + "\n";
      _loc1_ += "Chance of pirate spawn : 1 / " + _loc5_ + " chance every 10 seconds.\n";
      _loc1_ += "Chance of monster spawn : 1 / " + _loc4_ + " chance every 10 seconds.\n";
      _loc1_ += "Total attacking : " + ShipManager.mPlayerShip.getTotalAttacking() + "\n";
      _loc1_ += "Level Factor (danger) : " + _loc2_ + "\n";
      _loc1_ += "Level Factor (non - danger) : " + _loc3_ + "\n";
      Hud.displayDebugInfo(_loc1_);
   }
   static function getShips()
   {
      return ShipManager.mGroup.getAllElements();
   }
   static function retreatNPCs()
   {
      var _loc3_ = ShipManager.mGroup.getAllElements();
      var _loc1_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         _loc1_ = _loc3_[_loc2_];
         if(!_loc1_.isHuman() && !<mapElement.ship.NpcShip>(_loc1_).isPermenant() && !_loc1_.isSinking() && _loc1_.isVisible())
         {
            <mapElement.ship.NpcShip>(_loc1_).retreat();
         }
      }
   }
   static function createCaptainCrawfish()
   {
      var _loc1_ = ShipManager.createShip(new flash.geom.Point(11, 46), false, "Captain Crawfish", ShipManager.mShipTypes[12], true, BattleMap.ZONE_LAWLESS);
      _loc1_.addEventListener("ChangeState", ShipManager.crawfishChangeStateEvent);
      _loc1_.addEventListener("MaximumDamageTaken", ShipManager.crawfishMaximumDamageEvent);
      _loc1_.setCollisionDamage(3.5);
      _loc1_.setCollisionDamageFactor(0.2);
      _loc1_.setTargetRange(95, 180);
      <mapElement.ship.NpcShip>(_loc1_).setCannonSpecs(500, 0.4, 1);
      _loc1_.setInvincible(true);
      if(ShipManager.mPlayerShipLevel == 6)
      {
         ShipManager.mCrawfishVulnerable = true;
      }
   }
   static function removeCaptainCrawfish(crawfish)
   {
      ShipManager.removeNPCShip(crawfish, true);
   }
   static function createShip(position, human, name, data, permenant, attackRange) /*: 10 5 7 3 6 9 8 */
   {
      if(position == null || position == undefined)
      {
         trace("ShipManager :: createShip( " + arguments + " ) : ERROR : cannot create ship at null position.");
      }
      var _loc2_ = undefined;
      if(name == undefined)
      {
         name = ShipManager.getRandomName();
      }
      if(human)
      {
         ShipManager.mPlayerShip = new mapElement.ship.PlayerShip(ShipManager.mPlayerContainer, position, "BattleMap/assets/ship.swf");
         ShipManager.mPlayerShip.addEventListener("CannonFired", ShipManager.cannonFiredEvent);
         ShipManager.mPlayerShip.setHuman(true);
         _loc2_ = <mapElement.ship.Ship>(ShipManager.mPlayerShip);
         ShipManager.mPlayerShipLevel = BattleMap.TRADE_DATA.player.ship.sType.id;
      }
      else
      {
         _loc2_ = new mapElement.ship.NpcShip(ShipManager.mShipContainer, position, "BattleMap/assets/ship.swf");
      }
      trace("ShipManager :: creating Ship : position : " + _loc2_.getGridPosition() + " human : " + human + " name : " + name);
      if(data == undefined)
      {
         _loc4_ = utils.Utils.pickRandomNumber([7, 8, 9]);
         if(ShipManager.mPlayerShipLevel > 2 || utils.Utils.getRandomNumber(1, 10, Math.round) == 1)
         {
            _loc4_ = utils.Utils.pickRandomNumber([7, 8, 9, 10, 11]);
         }
         data = ShipManager.mShipTypes[_loc4_];
      }
      _loc2_.setName(name);
      _loc2_.setData(data);
      if(!permenant)
      {
         _loc2_.display();
      }
      else
      {
         <mapElement.ship.NpcShip>(_loc2_).setPermenant(true);
         <mapElement.ship.NpcShip>(_loc2_).setAttackTarget(ShipManager.mPlayerShip);
         MapGrid.updateNode(_loc2_, false);
         if(attackRange)
         {
            <mapElement.ship.NpcShip>(_loc2_).setAttackRange(attackRange);
         }
      }
      _loc2_.setWaveContainer(ShipManager.mWaveContainer);
      _loc2_.setCannonBallContainer(ShipManager.mAboveShipContainer);
      _loc2_.setID(ShipManager.mGroup.addElement(_loc2_));
      _loc2_.addEventListener("CheckCannonTarget", ShipManager.checkCannonTargetEvent);
      _loc2_.addEventListener("ShipSinking", ShipManager.shipSinkingEvent);
      _loc2_.addEventListener("ShipDestroyed", ShipManager.shipDestroyedEvent);
      _loc2_.addEventListener("ReachedTarget", ShipManager.reachedTargetEvent);
      _loc2_.addEventListener("EnteredInsultRange", ShipManager.enteredInsultRangeEvent);
      return _loc2_;
   }
   static function createMonster(position)
   {
      if(position == null || position == undefined)
      {
         trace("ShipManager :: createMonster( " + arguments + " ) : ERROR : cannot create ship at null position.");
      }
      trace("ShipManager :: Creating Monster");
      var _loc2_ = undefined;
      _loc2_ = new mapElement.ship.Monster(ShipManager.mShipContainer, position, "BattleMap/assets/monster.swf");
      _loc2_.display();
      _loc2_.setWaveContainer(ShipManager.mWaveContainer);
      _loc2_.setCannonBallContainer(ShipManager.mAboveShipContainer);
      _loc2_.setID(ShipManager.mGroup.addElement(_loc2_));
      _loc2_.setName(ShipManager.getRandomName(true));
      _loc2_.showDamage(true);
      _loc2_.addEventListener("ShipDestroyed", ShipManager.shipDestroyedEvent);
      return _loc2_;
   }
   static function getPlayerShip()
   {
      return ShipManager.mPlayerShip;
   }
   static function getShip(name)
   {
      return ShipManager.mGroup.getElementByID(name);
   }
   static function update(blockPlayerRotation)
   {
      if(!ShipManager.mPlayerInAutoPilot && !blockPlayerRotation)
      {
         ShipManager.mPlayerShip.setTarget(ShipManager.mPlayerContainer._xmouse, ShipManager.mPlayerContainer._ymouse);
      }
      ShipManager.checkHits();
      ShipManager.mGroup.groupApply(0, "update");
   }
   static function updatePlayerPosition(position)
   {
      ShipManager.mPlayerShip.setNode(position);
      ShipManager.updateZone(position);
      Hud.updatePlayerMapPosition(position);
   }
   static function updateZone(position)
   {
      var _loc1_ = undefined;
      ShipManager.mHazardZone = false;
      for(var _loc2_ = 0; _loc2_ < BattleMap.ZONES.length; _loc2_++)
      {
         _loc1_ = BattleMap.ZONES[_loc2_];
         if(position.x >= _loc1_.min.x && position.x <= _loc1_.max.x && position.y >= _loc1_.min.y && position.y <= _loc1_.max.y)
         {
            ShipManager.mZone = _loc1_;
            if(ShipManager.mZone.name == BattleMap.ZONE_ROCKY.name || ShipManager.mZone.name == BattleMap.ZONE_STORMY.name)
            {
               ShipManager.mHazardZone = true;
            }
            return;
         }
      }
      ShipManager.mZone = BattleMap.ZONE_NEUTRAL;
   }
   static function setWind(wind)
   {
      ShipManager.mWind = wind;
      ShipManager.mGroup.groupApply(0, "setWind", [wind]);
   }
   static function mousePressEvent()
   {
      ShipManager.mPlayerInAutoPilot = false;
      ShipManager.mPlayerShip.clearTarget();
   }
   static function updatePlayerVelocity()
   {
      ShipManager.mUpdatePlayerVelocity = true;
      ShipManager.mBlockPlayerFire = true;
      ShipManager.mPlayerShip.accelerate(true);
   }
   static function mouseReleaseEvent()
   {
      if(!ShipManager.mPlayerShip.isSinking())
      {
         ShipManager.mPlayerShip.fire(ShipManager.mPlayerContainer._xmouse, ShipManager.mPlayerContainer._ymouse);
      }
   }
   static function spacePressEvent()
   {
   }
   static function spaceReleaseEvent()
   {
      ShipManager.mPlayerInAutoPilot = false;
      ShipManager.mPlayerShip.clearTarget();
      if(ShipManager.mPlayerShip.isAccelerating())
      {
         ShipManager.raiseAnchor(false);
      }
      else
      {
         ShipManager.raiseAnchor(true);
      }
   }
   static function raiseAnchor(raise)
   {
      if(raise == undefined)
      {
         raise = true;
      }
      ShipManager.mPlayerShip.accelerate(raise);
      Hud.displayAnchor(!raise);
   }
   static function removeAllShips(onlyNpc)
   {
      var _loc3_ = ShipManager.mGroup.getAllElements();
      var _loc1_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         _loc1_ = _loc3_[_loc2_];
         if(_loc1_.isHuman())
         {
            if(!onlyNpc)
            {
               ShipManager.mGroup.removeElement(_loc1_.getID());
               _loc1_.destroy();
            }
         }
         else
         {
            ShipManager.removeNPCShip(_loc1_);
         }
      }
   }
   static function movePlayerToPosition(position, mapElement)
   {
      ShipManager.mPlayerInAutoPilot = true;
      Hud.displayAnchor(false);
      ShipManager.mPlayerShip.moveToTarget(position, mapElement);
   }
   static function cannonFiredEvent(e)
   {
      Hud.cannonReload(e.cannonIndex, e.reloadTime);
   }
   static function checkCannonTargetEvent(e)
   {
      ShipManager.checkCannonHits(e.clip, e.ship);
   }
   static function shipSinkingEvent(e)
   {
      if(e.ship.isHuman())
      {
         Hud.setPointer("busy");
      }
   }
   static function crawfishChangeStateEvent(e)
   {
      trace("ShipManager :: new crawfish state : " + e.state);
      ShipManager.mCrawfishState = e.state;
      if(e.state == "ATTACK")
      {
         ShipManager.retreatNPCs();
         ShipManager.mPlayerShip.showDamage(true);
         ShipManager.mPlayerShip.updateSpecialAttacking(1);
      }
      else if(e.state == "IDLE" || e.state == "RETREAT")
      {
         ShipManager.mPlayerShip.updateSpecialAttacking(-1);
      }
   }
   static function crawfishMaximumDamageEvent(e) /*: 5 4 */
   {
      if(ShipManager.mCrawfishVulnerable && !ShipManager.mPlayerShip.isSinking())
      {
         ShipManager.mPlayerShip.setInvincible(true);
         _loc1_ = e.ship;
         _loc1_.retreat();
         ShipManager.mCrawfishVulnerable = false;
         MapGrid.clearNodeAtPosition(_loc1_.getInitialNode());
         ShipManager.dispatchEvent({type: "CrawfishDestroyed", ship: _loc1_});
      }
   }
   static function shipDestroyedEvent(e) /*: 4 3 */
   {
      var _loc1_ = e.ship;
      trace("SHIP DESTROYED : " + _loc1_.getName());
      if(_loc1_.isHuman())
      {
         ShipManager.mPlayerInAutoPilot = false;
         BattleMap.TRADE_INTERFACE.shipDied();
         ShipManager.dispatchEvent({type: "PlayerKilled"});
         BattleMap.doTrackingEvent("LostShip", String(_loc1_.getShipID()));
      }
      else
      {
         if(<mapElement.ship.NpcShip>(_loc1_).isMonster())
         {
            BattleMap.doTrackingEvent("SankMonster", String(_loc1_.getShipID()));
         }
         else
         {
            BattleMap.doTrackingEvent("SankPirate", String(_loc1_.getShipID()));
         }
         if(<flash.geom.Point>(_loc1_.getGridPosition()).equals(ShipManager.mPlayerShip.getGridPosition()))
         {
            BattleMap.TRADE_INTERFACE.doSalvage(_loc1_.getShipID());
         }
         else
         {
            ShipManager.dropBooty(_loc1_);
         }
         ShipManager.removeNPCShip(_loc1_, true);
      }
   }
   static function removeNPCShip(ship, includePermenant)
   {
      if(<mapElement.ship.NpcShip>(ship).isMonster() || ship.getName() == "Crawfish")
      {
         ShipManager.mPlayerShip.updateSpecialAttacking(-1);
      }
      else
      {
         ShipManager.mPlayerShip.releaseAttackSlot(<mapElement.ship.NpcShip>(ship).getAttackSlot());
      }
      <mapElement.ship.NpcShip>(ship).stopAttack();
      if(!<mapElement.ship.NpcShip>(ship).isPermenant() || includePermenant)
      {
         if(<mapElement.ship.NpcShip>(ship).isPermenant())
         {
            MapGrid.clearNodeAtPosition(<mapElement.ship.NpcShip>(ship).getInitialNode());
         }
         ShipManager.mGroup.removeElement(ship.getID());
         ship.destroy();
      }
      else
      {
         ship.remove();
      }
      if(ShipManager.mPlayerShip.getTotalAttacking() < 1)
      {
         ShipManager.mPlayerShip.showDamage(false);
      }
   }
   static function enteredInsultRangeEvent(e)
   {
      if(e.ship.getName() == "Crawfish")
      {
         BattleMap.checkTutorialEvent(BattleMap.TUTORIAL_EVENT_CRAWFISH);
      }
      else
      {
         BattleMap.TRADE_INTERFACE.doInsult(ShipManager.getRandomName());
      }
   }
   static function reachedTargetEvent(e) /*: 4 1 */
   {
      ShipManager.mPlayerInAutoPilot = false;
      if(e.ship.isHuman())
      {
         trace("ShipManager :: Reached Target!");
         ShipManager.dispatchEvent({type: "PlayerReachedIsland", mapElement: e.mapElement});
      }
   }
   static function elementDistanceFromPlayer(element, distance)
   {
      var _loc2_ = element.getGridPosition();
      var _loc1_ = ShipManager.mPlayerShip.getGridPosition();
      if(Math.abs(_loc2_.x - _loc1_.x) <= distance && Math.abs(_loc2_.y - _loc1_.y) <= distance)
      {
         return true;
      }
      else
      {
         return false;
      }
   }
   static function dropBooty(ship)
   {
      var _loc2_ = ship.getGridPosition();
      var _loc1_ = new mapElement.Booty(ShipManager.mWaveContainer, _loc2_, "BattleMap/assets/salvage.swf", ship.getShipID(), 2, true);
      ShipManager.mActiveBooty.push(_loc1_);
      _loc1_.setMapPosition(ship.getMapPosition());
   }
   static function checkCannonHits(ball, ship)
   {
      var _loc6_ = undefined;
      var _loc2_ = undefined;
      var _loc4_ = ShipManager.mGroup.getAllElements();
      for(var _loc1_ = 0; _loc1_ < _loc4_.length; _loc1_++)
      {
         _loc2_ = _loc4_[_loc1_];
         if(!_loc2_.isSinking())
         {
            if(CollisionDetection.checkForCollision(ball.hit, _loc2_.getHitClip(), 0))
            {
               _loc2_.cannonBallHit(ship, ball);
               return;
            }
         }
      }
      ship.cannonBallMissed(ball);
   }
   static function createWaves()
   {
      for(var _loc1_ = 1; _loc1_ <= 10; _loc1_++)
      {
         ShipManager.createWave();
      }
   }
   static function createWave()
   {
      var _loc4_ = ShipManager.mWaveContainer.getNextHighestDepth();
      var wave = ShipManager.mWaveContainer.attachMovie("Wave", "wave" + _loc4_, _loc4_);
      var _loc1_ = MapGrid.getMapPosition();
      var _loc3_ = Math.random() * com.poptropica.models.PopModelConst.__get__gameplayWidth();
      var _loc2_ = Math.random() * com.poptropica.models.PopModelConst.__get__gameplayHeight();
      wave._x = _loc3_ - _loc1_.x;
      wave._y = _loc2_ - _loc1_.y;
      wave.initX = _loc3_;
      wave.initY = _loc2_;
      wave._rotation = 45 + Math.random() * 10 - 5;
      wave.baseScale = wave._xscale = wave._yscale = Math.random() * 50 + 100;
      if(Math.random() < 0.5)
      {
         wave._xscale *= -1;
      }
      wave.t = Math.random() * 6;
      var _loc5_ = function()
      {
         if(!ShipManager.mPaused)
         {
            ShipManager.moveWave(wave);
         }
      };
      wave.onEnterFrame = mx.utils.Delegate.create(ShipManager, _loc5_);
   }
   static function moveWave(clip)
   {
      var _loc2_ = MapGrid.getMapPosition();
      clip.t += 0.05;
      clip._yscale = clip.baseScale / 2 + Math.sin(clip.t) * 50;
      clip._alpha = 50 + 50 * Math.sin(clip.t);
      if(clip._alpha == 0)
      {
         clip._x = clip.initX - _loc2_.x;
         clip._y = clip.initY - _loc2_.y;
      }
   }
   static function acceleratePlayer()
   {
      ShipManager.mPlayerShip.accelerate(true);
      ShipManager.mBlockPlayerFire = true;
   }
   static function updateNPCs()
   {
      var _loc7_ = ShipManager.mGroup.getElementsOfKind(undefined, "isHuman", [], false);
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      var _loc5_ = ShipManager.mPlayerShip.getGridPosition();
      for(var _loc4_ = 0; _loc4_ < _loc7_.length; _loc4_++)
      {
         _loc2_ = _loc7_[_loc4_];
         if(_loc2_.getState() == mapElement.ship.NpcShip.STATE_ATTACK)
         {
            _loc6_ = flash.geom.Point.distance(_loc2_.getMapPosition(), ShipManager.mPlayerShip.getMapPosition());
            if(_loc6_ >= ShipManager.MAXIMUM_ENEMY_DISTANCE)
            {
               ShipManager.removeNPCShip(_loc2_);
            }
            else
            {
               _loc3_ = _loc2_.getAttackRange();
               if(_loc3_ == null || _loc5_.x >= _loc3_.min.x && _loc5_.y >= _loc3_.min.y && _loc5_.x <= _loc3_.max.x && _loc5_.y <= _loc3_.max.y)
               {
                  _loc2_.pursueTarget();
                  _loc2_.setHazardZone(ShipManager.mHazardZone);
               }
               else
               {
                  _loc2_.returnToInitialNode();
               }
            }
         }
      }
      ShipManager.mNPCUpdateTimer = _global.setTimeout(ShipManager.updateNPCs, ShipManager.NPC_UPDATE_FREQUENCY);
   }
   static function spawnNPC()
   {
      var _loc3_ = undefined;
      var _loc5_ = undefined;
      var _loc9_ = undefined;
      var _loc7_ = undefined;
      if(ShipManager.mPlayerShip.canAttack() && ShipManager.mCrawfishState == "IDLE" && !ShipManager.mCrawfishDeathSequence)
      {
         trace("ShipManager :: Spawning npc");
         _loc7_ = ShipManager.mPlayerShip.getGridPosition();
         _loc2_ = ShipManager.mPlayerShipLevel;
         _loc6_ = ShipManager.mPlayerShipLevel;
         if(_loc2_ > 2)
         {
            _loc2_ = 2;
         }
         _loc8_ = (3 - _loc2_) * (ShipManager.mPlayerShip.getTotalAttacking() + 1);
         _loc13_ = (10 - _loc6_) * (ShipManager.mPlayerShip.getTotalAttacking() + 1);
         _loc15_ = (3 - _loc2_) * (ShipManager.mPlayerShip.getTotalAttacking() * 6 + 1);
         _loc10_ = (20 - _loc6_) * (ShipManager.mPlayerShip.getTotalAttacking() * 6 + 1);
         _loc12_ = utils.Utils.getRandomNumber(1, _loc8_, Math.round) == 1;
         _loc14_ = utils.Utils.getRandomNumber(1, _loc13_, Math.round) == 1;
         _loc16_ = utils.Utils.getRandomNumber(1, _loc15_, Math.round) == 1;
         _loc11_ = utils.Utils.getRandomNumber(1, _loc10_, Math.round) == 1;
         _loc4_ = false;
         if(_loc11_ || _loc16_ && ShipManager.mZone.name == BattleMap.ZONE_MONSTER.name)
         {
            _loc3_ = ShipManager.createMonster(MapGrid.getRandomNodeNearNode(ShipManager.mPlayerShip.getGridPosition(), 5));
            <mapElement.ship.Monster>(_loc3_).attackShip(ShipManager.mPlayerShip);
            ShipManager.mPlayerShip.updateSpecialAttacking(1);
            _loc4_ = true;
         }
         else if(_loc14_ || _loc12_ && ShipManager.mZone.name == BattleMap.ZONE_LAWLESS.name)
         {
            _loc5_ = ShipManager.mPlayerShip.getAttackSlot();
            _loc9_ = new flash.geom.Point(_loc7_.x + _loc5_.x, _loc7_.y + _loc5_.y);
            _loc3_ = ShipManager.createShip(MapGrid.getRandomNodeNearNode(_loc9_, 5), false);
            <mapElement.ship.NpcShip>(_loc3_).attackShip(ShipManager.mPlayerShip, _loc5_);
            _loc4_ = true;
         }
         if(_loc4_)
         {
            ShipManager.mPlayerShip.showDamage();
            _loc3_.showDamage();
         }
      }
      ShipManager.mNPCSpawnTimer = _global.setTimeout(ShipManager.spawnNPC, ShipManager.NPC_ENCOUNTER_FREQUENCY);
   }
   static function stopNPCSpawn()
   {
      _global.clearTimeout(ShipManager.mNPCSpawnTimer);
   }
   static function getPlayerZone()
   {
      return ShipManager.mZone;
   }
   static function checkHits()
   {
      var _loc6_ = ShipManager.mGroup.getAllElements();
      var _loc2_ = undefined;
      var _loc1_ = undefined;
      var _loc7_ = undefined;
      var _loc8_ = undefined;
      for(var _loc5_ = 0; _loc5_ < _loc6_.length; _loc5_++)
      {
         _loc1_ = _loc6_[_loc5_];
         ShipManager.checkStaticHits(_loc1_);
         for(_loc3_ = _loc5_ + 1; _loc3_ < _loc6_.length; _loc3_++)
         {
            _loc2_ = _loc6_[_loc3_];
            if(_loc1_.isVisible() && _loc2_.isVisible() && !<mapElement.ship.NpcShip>(_loc1_).isRetreating() && !<mapElement.ship.NpcShip>(_loc2_).isRetreating())
            {
               _loc7_ = _loc2_.getGridPosition();
               _loc8_ = _loc1_.getGridPosition();
               _loc4_ = 2;
               if(Math.abs(_loc7_.x - _loc8_.x) < _loc4_ && Math.abs(_loc7_.y - _loc8_.y) < _loc4_)
               {
                  _loc1_.checkHitsBetweenShips(_loc2_);
               }
            }
         }
      }
      ShipManager.checkActiveBooty();
   }
   static function checkStaticHits(ship)
   {
      var _loc4_ = ship.getGridPosition();
      var _loc2_ = MapGrid.getNodeData(_loc4_);
      var _loc1_ = _loc2_.element;
      var _loc5_ = false;
      var _loc6_ = undefined;
      if(_loc2_.path != 1 && ship.isVisible() && _loc1_.isStatic())
      {
         _loc5_ = ship.checkHits(_loc1_);
         if(ship.isHuman() && _loc1_.isCollectable())
         {
            BattleMap.TRADE_INTERFACE.doSalvage(<mapElement.Booty>(_loc1_).getValue());
            MapGrid.clearNode(_loc1_);
            _loc1_.destroy();
         }
      }
   }
   static function checkActiveBooty()
   {
      if(ShipManager.mActiveBooty.length > 0)
      {
         _loc1_ = undefined;
         for(_loc2_ = 0; _loc2_ < ShipManager.mActiveBooty.length; _loc2_++)
         {
            _loc1_ = ShipManager.mActiveBooty[_loc2_];
            if(_loc1_.isVisible())
            {
               _loc4_ = ShipManager.mPlayerShip.getGridPosition();
               _loc3_ = _loc1_.getGridPosition();
               _loc5_ = 2;
               if(Math.abs(_loc4_.x - _loc3_.x) < _loc5_ && Math.abs(_loc4_.y - _loc3_.y) < _loc5_)
               {
                  if(ShipManager.mPlayerShip.checkHits(_loc1_))
                  {
                     BattleMap.TRADE_INTERFACE.doSalvage(<mapElement.Booty>(_loc1_).getValue());
                     ShipManager.removeActiveBooty(_loc2_, _loc1_);
                     return;
                  }
               }
            }
            else
            {
               ShipManager.removeActiveBooty(_loc2_, _loc1_);
               return;
            }
         }
      }
   }
   static function removeActiveBooty(index, booty)
   {
      booty.destroy();
      ShipManager.mActiveBooty.splice(index, 1);
   }
   static function getRandomName(monster)
   {
      var _loc1_ = ShipManager.mPirateNames[utils.Utils.getRandomNumber(0, ShipManager.mPirateNames.length, Math.floor)];
      if(monster)
      {
         return ShipManager.mMonsterNames[utils.Utils.getRandomNumber(0, ShipManager.mMonsterNames.length, Math.floor)];
      }
      var _loc2_ = ShipManager.mAdjectives[utils.Utils.getRandomNumber(0, ShipManager.mAdjectives.length, Math.floor)];
      return _loc1_ + " the " + _loc2_;
   }
}
