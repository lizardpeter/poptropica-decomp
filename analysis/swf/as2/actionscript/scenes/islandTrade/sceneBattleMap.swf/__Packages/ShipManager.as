class ShipManager
{
   static var addEventListener;
   static var dispatchEvent;
   static var mAboveShipContainer;
   static var mGroup;
   static var mMapContainer;
   static var mPlayerContainer;
   static var mPlayerShip;
   static var mShipContainer;
   static var mShipTypes;
   static var mWaveContainer;
   static var mWind;
   static var mZone;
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
   static var mPirateNames = ["La Chuck","Blue Beard","Black Beard","Thomas","James","Henry","William","Red Beard","Horatio","Hook","Jack","Lothar","Hans","Grey Beard","Guybrash","Pugwash","Cervantes","Nathaniel","Long John","Red","Henry","Jean-Luc","Davy Jones"];
   static var mMonsterNames = ["Cthulhu","Jaws","Moby Dick","Sammy"];
   static var mAdjectives = ["Angry","Spiteful","Terrible","Mad","Horrible","Fearful","Abominable","Foul","Despicable","Repugnant","Horrid","Happy","Sad","Vengeful","Spiteful","Irritable","Brave","Silver","Wrathful","Wretched","Obnoxious","Odious","Ferocious"];
   static var mActiveBooty = new Array();
   static var mCrawfishState = "IDLE";
   static var mBlockPlayerFire = false;
   static var mUpdatePlayerVelocity = false;
   static var mHazardZone = false;
   static var mCrawfishDeathSequence = false;
   function ShipManager()
   {
   }
   static function init(waveContainer, mapContainer, playerContainer, shipContainer, aboveShipContainer)
   {
      mShipTypes = BattleMap.TRADE_DATA.shipTypes;
      mWaveContainer = waveContainer;
      mMapContainer = mapContainer;
      mPlayerContainer = playerContainer;
      mShipContainer = shipContainer;
      mAboveShipContainer = aboveShipContainer;
      mGroup = new GroupManager();
      mx.events.EventDispatcher.initialize(ShipManager);
   }
   static function start()
   {
      createWaves();
      spawnNPC();
      updateNPCs();
   }
   static function pause(pauseNow)
   {
      if(pauseNow == undefined)
      {
         pauseNow = true;
      }
      mPaused = pauseNow;
      if(mPaused)
      {
         if(mNPCSpawnTimer != -1)
         {
            _global.clearTimeout(mNPCSpawnTimer);
            mNPCSpawnTimer = null;
         }
         if(mNPCUpdateTimer != -1)
         {
            _global.clearTimeout(mNPCUpdateTimer);
            mNPCUpdateTimer = null;
         }
      }
      else
      {
         if(mNPCSpawnTimer == null)
         {
            spawnNPC();
         }
         if(mNPCUpdateTimer == null)
         {
            updateNPCs();
         }
      }
   }
   static function showDebug()
   {
      var _loc1_;
      var _loc2_ = mPlayerShipLevel;
      var _loc3_ = mPlayerShipLevel;
      if(_loc2_ > 2)
      {
         _loc2_ = 2;
      }
      var _loc6_ = (3 - _loc2_) * (mPlayerShip.getTotalAttacking() + 1);
      var _loc8_ = (10 - _loc3_) * (mPlayerShip.getTotalAttacking() + 1);
      var _loc9_ = (3 - _loc2_) * (mPlayerShip.getTotalAttacking() * 6 + 1);
      var _loc7_ = (20 - _loc3_) * (mPlayerShip.getTotalAttacking() * 6 + 1);
      var _loc5_ = _loc8_;
      var _loc4_ = _loc7_;
      if(mZone.name == BattleMap.ZONE_MONSTER.name)
      {
         _loc4_ = _loc9_;
      }
      else if(mZone.name == BattleMap.ZONE_LAWLESS.name)
      {
         _loc5_ = _loc6_;
      }
      _loc1_ = "Current Zone : " + mZone.name + "\n";
      _loc1_ += "Ship level : " + mPlayerShipLevel + "\n";
      _loc1_ += "Chance of pirate spawn : 1 / " + _loc5_ + " chance every 10 seconds.\n";
      _loc1_ += "Chance of monster spawn : 1 / " + _loc4_ + " chance every 10 seconds.\n";
      _loc1_ += "Total attacking : " + mPlayerShip.getTotalAttacking() + "\n";
      _loc1_ += "Level Factor (danger) : " + _loc2_ + "\n";
      _loc1_ += "Level Factor (non - danger) : " + _loc3_ + "\n";
      Hud.displayDebugInfo(_loc1_);
   }
   static function getShips()
   {
      return mGroup.getAllElements();
   }
   static function retreatNPCs()
   {
      var _loc3_ = mGroup.getAllElements();
      var _loc1_;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc1_ = _loc3_[_loc2_];
         if(!_loc1_.isHuman() && !mapElement.ship.NpcShip(_loc1_).isPermenant() && !_loc1_.isSinking() && _loc1_.isVisible())
         {
            mapElement.ship.NpcShip(_loc1_).retreat();
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   static function createCaptainCrawfish()
   {
      var _loc1_ = createShip(new flash.geom.Point(11,46),false,"Captain Crawfish",mShipTypes[12],true,BattleMap.ZONE_LAWLESS);
      _loc1_.addEventListener("ChangeState",crawfishChangeStateEvent);
      _loc1_.addEventListener("MaximumDamageTaken",crawfishMaximumDamageEvent);
      _loc1_.setCollisionDamage(3.5);
      _loc1_.setCollisionDamageFactor(0.2);
      _loc1_.setTargetRange(95,180);
      mapElement.ship.NpcShip(_loc1_).setCannonSpecs(500,0.4,1);
      _loc1_.setInvincible(true);
      if(mPlayerShipLevel == 6)
      {
         mCrawfishVulnerable = true;
      }
   }
   static function removeCaptainCrawfish(crawfish)
   {
      removeNPCShip(crawfish,true);
   }
   static function createShip(position, human, name, data, permenant, attackRange)
   {
      if(position == null || position == undefined)
      {
         trace("ShipManager :: createShip( " + arguments + " ) : ERROR : cannot create ship at null position.");
      }
      var _loc2_;
      if(name == undefined)
      {
         name = getRandomName();
      }
      if(human)
      {
         mPlayerShip = new mapElement.ship.PlayerShip(mPlayerContainer,position,"BattleMap/assets/ship.swf");
         mPlayerShip.addEventListener("CannonFired",cannonFiredEvent);
         mPlayerShip.setHuman(true);
         _loc2_ = mapElement.ship.Ship(mPlayerShip);
         mPlayerShipLevel = BattleMap.TRADE_DATA.player.ship.sType.id;
      }
      else
      {
         _loc2_ = new mapElement.ship.NpcShip(mShipContainer,position,"BattleMap/assets/ship.swf");
      }
      trace("ShipManager :: creating Ship : position : " + _loc2_.getGridPosition() + " human : " + human + " name : " + name);
      var _loc4_;
      if(data == undefined)
      {
         _loc4_ = utils.Utils.pickRandomNumber([7,8,9]);
         if(mPlayerShipLevel > 2 || utils.Utils.getRandomNumber(1,10,Math.round) == 1)
         {
            _loc4_ = utils.Utils.pickRandomNumber([7,8,9,10,11]);
         }
         data = mShipTypes[_loc4_];
      }
      _loc2_.setName(name);
      _loc2_.setData(data);
      if(!permenant)
      {
         _loc2_.display();
      }
      else
      {
         mapElement.ship.NpcShip(_loc2_).setPermenant(true);
         mapElement.ship.NpcShip(_loc2_).setAttackTarget(mPlayerShip);
         MapGrid.updateNode(_loc2_,false);
         if(attackRange)
         {
            mapElement.ship.NpcShip(_loc2_).setAttackRange(attackRange);
         }
      }
      _loc2_.setWaveContainer(mWaveContainer);
      _loc2_.setCannonBallContainer(mAboveShipContainer);
      _loc2_.setID(mGroup.addElement(_loc2_));
      _loc2_.addEventListener("CheckCannonTarget",checkCannonTargetEvent);
      _loc2_.addEventListener("ShipSinking",shipSinkingEvent);
      _loc2_.addEventListener("ShipDestroyed",shipDestroyedEvent);
      _loc2_.addEventListener("ReachedTarget",reachedTargetEvent);
      _loc2_.addEventListener("EnteredInsultRange",enteredInsultRangeEvent);
      return _loc2_;
   }
   static function createMonster(position)
   {
      if(position == null || position == undefined)
      {
         trace("ShipManager :: createMonster( " + arguments + " ) : ERROR : cannot create ship at null position.");
      }
      trace("ShipManager :: Creating Monster");
      var _loc2_;
      _loc2_ = new mapElement.ship.Monster(mShipContainer,position,"BattleMap/assets/monster.swf");
      _loc2_.display();
      _loc2_.setWaveContainer(mWaveContainer);
      _loc2_.setCannonBallContainer(mAboveShipContainer);
      _loc2_.setID(mGroup.addElement(_loc2_));
      _loc2_.setName(getRandomName(true));
      _loc2_.showDamage(true);
      _loc2_.addEventListener("ShipDestroyed",shipDestroyedEvent);
      return _loc2_;
   }
   static function getPlayerShip()
   {
      return mPlayerShip;
   }
   static function getShip(name)
   {
      return mGroup.getElementByID(name);
   }
   static function update(blockPlayerRotation)
   {
      if(!mPlayerInAutoPilot && !blockPlayerRotation)
      {
         mPlayerShip.setTarget(mPlayerContainer._xmouse,mPlayerContainer._ymouse);
      }
      checkHits();
      mGroup.groupApply(0,"update");
   }
   static function updatePlayerPosition(position)
   {
      mPlayerShip.setNode(position);
      updateZone(position);
      Hud.updatePlayerMapPosition(position);
   }
   static function updateZone(position)
   {
      var _loc1_;
      mHazardZone = false;
      var _loc2_ = 0;
      while(_loc2_ < BattleMap.ZONES.length)
      {
         _loc1_ = BattleMap.ZONES[_loc2_];
         if(position.x >= _loc1_.min.x && position.x <= _loc1_.max.x && position.y >= _loc1_.min.y && position.y <= _loc1_.max.y)
         {
            mZone = _loc1_;
            if(mZone.name == BattleMap.ZONE_ROCKY.name || mZone.name == BattleMap.ZONE_STORMY.name)
            {
               mHazardZone = true;
            }
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
      mZone = BattleMap.ZONE_NEUTRAL;
   }
   static function setWind(wind)
   {
      mWind = wind;
      mGroup.groupApply(0,"setWind",[wind]);
   }
   static function mousePressEvent()
   {
      mPlayerInAutoPilot = false;
      mPlayerShip.clearTarget();
   }
   static function updatePlayerVelocity()
   {
      mUpdatePlayerVelocity = true;
      mBlockPlayerFire = true;
      mPlayerShip.accelerate(true);
   }
   static function mouseReleaseEvent()
   {
      if(!mPlayerShip.isSinking())
      {
         mPlayerShip.fire(mPlayerContainer._xmouse,mPlayerContainer._ymouse);
      }
   }
   static function spacePressEvent()
   {
   }
   static function spaceReleaseEvent()
   {
      mPlayerInAutoPilot = false;
      mPlayerShip.clearTarget();
      if(mPlayerShip.isAccelerating())
      {
         raiseAnchor(false);
      }
      else
      {
         raiseAnchor(true);
      }
   }
   static function raiseAnchor(raise)
   {
      if(raise == undefined)
      {
         raise = true;
      }
      mPlayerShip.accelerate(raise);
      Hud.displayAnchor(!raise);
   }
   static function removeAllShips(onlyNpc)
   {
      var _loc3_ = mGroup.getAllElements();
      var _loc1_;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc1_ = _loc3_[_loc2_];
         if(_loc1_.isHuman())
         {
            if(!onlyNpc)
            {
               mGroup.removeElement(_loc1_.getID());
               _loc1_.destroy();
            }
         }
         else
         {
            removeNPCShip(_loc1_);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   static function movePlayerToPosition(position, mapElement)
   {
      mPlayerInAutoPilot = true;
      Hud.displayAnchor(false);
      mPlayerShip.moveToTarget(position,mapElement);
   }
   static function cannonFiredEvent(e)
   {
      Hud.cannonReload(e.cannonIndex,e.reloadTime);
   }
   static function checkCannonTargetEvent(e)
   {
      checkCannonHits(e.clip,e.ship);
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
      mCrawfishState = e.state;
      if(e.state == "ATTACK")
      {
         retreatNPCs();
         mPlayerShip.showDamage(true);
         mPlayerShip.updateSpecialAttacking(1);
      }
      else if(e.state == "IDLE" || e.state == "RETREAT")
      {
         mPlayerShip.updateSpecialAttacking(-1);
      }
   }
   static function crawfishMaximumDamageEvent(e)
   {
      var _loc1_;
      if(mCrawfishVulnerable && !mPlayerShip.isSinking())
      {
         mPlayerShip.setInvincible(true);
         _loc1_ = e.ship;
         _loc1_.retreat();
         mCrawfishVulnerable = false;
         MapGrid.clearNodeAtPosition(_loc1_.getInitialNode());
         dispatchEvent({type:"CrawfishDestroyed",ship:_loc1_});
      }
   }
   static function shipDestroyedEvent(e)
   {
      var _loc1_ = e.ship;
      trace("SHIP DESTROYED : " + _loc1_.getName());
      if(_loc1_.isHuman())
      {
         mPlayerInAutoPilot = false;
         BattleMap.TRADE_INTERFACE.shipDied();
         dispatchEvent({type:"PlayerKilled"});
         BattleMap.doTrackingEvent("LostShip",String(_loc1_.getShipID()));
      }
      else
      {
         if(mapElement.ship.NpcShip(_loc1_).isMonster())
         {
            BattleMap.doTrackingEvent("SankMonster",String(_loc1_.getShipID()));
         }
         else
         {
            BattleMap.doTrackingEvent("SankPirate",String(_loc1_.getShipID()));
         }
         if(flash.geom.Point(_loc1_.getGridPosition()).equals(mPlayerShip.getGridPosition()))
         {
            BattleMap.TRADE_INTERFACE.doSalvage(_loc1_.getShipID());
         }
         else
         {
            dropBooty(_loc1_);
         }
         removeNPCShip(_loc1_,true);
      }
   }
   static function removeNPCShip(ship, includePermenant)
   {
      if(mapElement.ship.NpcShip(ship).isMonster() || ship.getName() == "Crawfish")
      {
         mPlayerShip.updateSpecialAttacking(-1);
      }
      else
      {
         mPlayerShip.releaseAttackSlot(mapElement.ship.NpcShip(ship).getAttackSlot());
      }
      mapElement.ship.NpcShip(ship).stopAttack();
      if(!mapElement.ship.NpcShip(ship).isPermenant() || includePermenant)
      {
         if(mapElement.ship.NpcShip(ship).isPermenant())
         {
            MapGrid.clearNodeAtPosition(mapElement.ship.NpcShip(ship).getInitialNode());
         }
         mGroup.removeElement(ship.getID());
         ship.destroy();
      }
      else
      {
         ship.remove();
      }
      if(mPlayerShip.getTotalAttacking() < 1)
      {
         mPlayerShip.showDamage(false);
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
         BattleMap.TRADE_INTERFACE.doInsult(getRandomName());
      }
   }
   static function reachedTargetEvent(e)
   {
      mPlayerInAutoPilot = false;
      if(e.ship.isHuman())
      {
         trace("ShipManager :: Reached Target!");
         dispatchEvent({type:"PlayerReachedIsland",mapElement:e.mapElement});
      }
   }
   static function elementDistanceFromPlayer(element, distance)
   {
      var _loc2_ = element.getGridPosition();
      var _loc1_ = mPlayerShip.getGridPosition();
      if(Math.abs(_loc2_.x - _loc1_.x) <= distance && Math.abs(_loc2_.y - _loc1_.y) <= distance)
      {
         return true;
      }
      return false;
   }
   static function dropBooty(ship)
   {
      var _loc2_ = ship.getGridPosition();
      var _loc1_ = new mapElement.Booty(mWaveContainer,_loc2_,"BattleMap/assets/salvage.swf",ship.getShipID(),2,true);
      mActiveBooty.push(_loc1_);
      _loc1_.setMapPosition(ship.getMapPosition());
   }
   static function checkCannonHits(ball, ship)
   {
      var _loc6_;
      var _loc2_;
      var _loc4_ = mGroup.getAllElements();
      var _loc1_ = 0;
      while(_loc1_ < _loc4_.length)
      {
         _loc2_ = _loc4_[_loc1_];
         if(!_loc2_.isSinking())
         {
            if(CollisionDetection.checkForCollision(ball.hit,_loc2_.getHitClip(),0))
            {
               _loc2_.cannonBallHit(ship,ball);
               return undefined;
            }
         }
         _loc1_ = _loc1_ + 1;
      }
      ship.cannonBallMissed(ball);
   }
   static function createWaves()
   {
      var _loc1_ = 1;
      while(_loc1_ <= 10)
      {
         createWave();
         _loc1_ = _loc1_ + 1;
      }
   }
   static function createWave()
   {
      var _loc4_ = mWaveContainer.getNextHighestDepth();
      var wave = mWaveContainer.attachMovie("Wave","wave" + _loc4_,_loc4_);
      var _loc1_ = MapGrid.getMapPosition();
      var _loc3_ = Math.random() * com.poptropica.models.PopModelConst.gameplayWidth;
      var _loc2_ = Math.random() * com.poptropica.models.PopModelConst.gameplayHeight;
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
         if(!mPaused)
         {
            moveWave(wave);
         }
      };
      wave.onEnterFrame = mx.utils.Delegate.create(ShipManager,_loc5_);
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
      mPlayerShip.accelerate(true);
      mBlockPlayerFire = true;
   }
   static function updateNPCs()
   {
      var _loc7_ = mGroup.getElementsOfKind(undefined,"isHuman",[],false);
      var _loc2_;
      var _loc3_;
      var _loc5_ = mPlayerShip.getGridPosition();
      var _loc4_ = 0;
      var _loc6_;
      while(_loc4_ < _loc7_.length)
      {
         _loc2_ = _loc7_[_loc4_];
         if(_loc2_.getState() == mapElement.ship.NpcShip.STATE_ATTACK)
         {
            _loc6_ = flash.geom.Point.distance(_loc2_.getMapPosition(),mPlayerShip.getMapPosition());
            if(_loc6_ >= MAXIMUM_ENEMY_DISTANCE)
            {
               removeNPCShip(_loc2_);
            }
            else
            {
               _loc3_ = _loc2_.getAttackRange();
               if(_loc3_ == null || _loc5_.x >= _loc3_.min.x && _loc5_.y >= _loc3_.min.y && _loc5_.x <= _loc3_.max.x && _loc5_.y <= _loc3_.max.y)
               {
                  _loc2_.pursueTarget();
                  _loc2_.setHazardZone(mHazardZone);
               }
               else
               {
                  _loc2_.returnToInitialNode();
               }
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      mNPCUpdateTimer = _global.setTimeout(updateNPCs,NPC_UPDATE_FREQUENCY);
   }
   static function spawnNPC()
   {
      var _loc3_;
      var _loc5_;
      var _loc9_;
      var _loc7_;
      var _loc2_;
      var _loc6_;
      var _loc8_;
      var _loc13_;
      var _loc15_;
      var _loc10_;
      var _loc12_;
      var _loc14_;
      var _loc16_;
      var _loc11_;
      var _loc4_;
      if(mPlayerShip.canAttack() && mCrawfishState == "IDLE" && !mCrawfishDeathSequence)
      {
         trace("ShipManager :: Spawning npc");
         _loc7_ = mPlayerShip.getGridPosition();
         _loc2_ = mPlayerShipLevel;
         _loc6_ = mPlayerShipLevel;
         if(_loc2_ > 2)
         {
            _loc2_ = 2;
         }
         _loc8_ = (3 - _loc2_) * (mPlayerShip.getTotalAttacking() + 1);
         _loc13_ = (10 - _loc6_) * (mPlayerShip.getTotalAttacking() + 1);
         _loc15_ = (3 - _loc2_) * (mPlayerShip.getTotalAttacking() * 6 + 1);
         _loc10_ = (20 - _loc6_) * (mPlayerShip.getTotalAttacking() * 6 + 1);
         _loc12_ = utils.Utils.getRandomNumber(1,_loc8_,Math.round) == 1;
         _loc14_ = utils.Utils.getRandomNumber(1,_loc13_,Math.round) == 1;
         _loc16_ = utils.Utils.getRandomNumber(1,_loc15_,Math.round) == 1;
         _loc11_ = utils.Utils.getRandomNumber(1,_loc10_,Math.round) == 1;
         _loc4_ = false;
         if(_loc11_ || _loc16_ && mZone.name == BattleMap.ZONE_MONSTER.name)
         {
            _loc3_ = createMonster(MapGrid.getRandomNodeNearNode(mPlayerShip.getGridPosition(),5));
            mapElement.ship.Monster(_loc3_).attackShip(mPlayerShip);
            mPlayerShip.updateSpecialAttacking(1);
            _loc4_ = true;
         }
         else if(_loc14_ || _loc12_ && mZone.name == BattleMap.ZONE_LAWLESS.name)
         {
            _loc5_ = mPlayerShip.getAttackSlot();
            _loc9_ = new flash.geom.Point(_loc7_.x + _loc5_.x,_loc7_.y + _loc5_.y);
            _loc3_ = createShip(MapGrid.getRandomNodeNearNode(_loc9_,5),false);
            mapElement.ship.NpcShip(_loc3_).attackShip(mPlayerShip,_loc5_);
            _loc4_ = true;
         }
         if(_loc4_)
         {
            mPlayerShip.showDamage();
            _loc3_.showDamage();
         }
      }
      mNPCSpawnTimer = _global.setTimeout(spawnNPC,NPC_ENCOUNTER_FREQUENCY);
   }
   static function stopNPCSpawn()
   {
      _global.clearTimeout(mNPCSpawnTimer);
   }
   static function getPlayerZone()
   {
      return mZone;
   }
   static function checkHits()
   {
      var _loc6_ = mGroup.getAllElements();
      var _loc2_;
      var _loc1_;
      var _loc7_;
      var _loc8_;
      var _loc5_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc5_ < _loc6_.length)
      {
         _loc1_ = _loc6_[_loc5_];
         checkStaticHits(_loc1_);
         _loc3_ = _loc5_ + 1;
         while(_loc3_ < _loc6_.length)
         {
            _loc2_ = _loc6_[_loc3_];
            if(_loc1_.isVisible() && _loc2_.isVisible() && !mapElement.ship.NpcShip(_loc1_).isRetreating() && !mapElement.ship.NpcShip(_loc2_).isRetreating())
            {
               _loc7_ = _loc2_.getGridPosition();
               _loc8_ = _loc1_.getGridPosition();
               _loc4_ = 2;
               if(Math.abs(_loc7_.x - _loc8_.x) < _loc4_ && Math.abs(_loc7_.y - _loc8_.y) < _loc4_)
               {
                  _loc1_.checkHitsBetweenShips(_loc2_);
               }
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc5_ = _loc5_ + 1;
      }
      checkActiveBooty();
   }
   static function checkStaticHits(ship)
   {
      var _loc4_ = ship.getGridPosition();
      var _loc2_ = MapGrid.getNodeData(_loc4_);
      var _loc1_ = _loc2_.element;
      var _loc5_ = false;
      var _loc6_;
      if(_loc2_.path != 1 && ship.isVisible() && _loc1_.isStatic())
      {
         _loc5_ = ship.checkHits(_loc1_);
         if(ship.isHuman() && _loc1_.isCollectable())
         {
            BattleMap.TRADE_INTERFACE.doSalvage(mapElement.Booty(_loc1_).getValue());
            MapGrid.clearNode(_loc1_);
            _loc1_.destroy();
         }
      }
   }
   static function checkActiveBooty()
   {
      var _loc1_;
      var _loc2_;
      var _loc4_;
      var _loc3_;
      var _loc5_;
      if(mActiveBooty.length > 0)
      {
         _loc2_ = 0;
         while(_loc2_ < mActiveBooty.length)
         {
            _loc1_ = mActiveBooty[_loc2_];
            if(!_loc1_.isVisible())
            {
               removeActiveBooty(_loc2_,_loc1_);
               return undefined;
            }
            _loc4_ = mPlayerShip.getGridPosition();
            _loc3_ = _loc1_.getGridPosition();
            _loc5_ = 2;
            if(Math.abs(_loc4_.x - _loc3_.x) < _loc5_ && Math.abs(_loc4_.y - _loc3_.y) < _loc5_)
            {
               if(mPlayerShip.checkHits(_loc1_))
               {
                  BattleMap.TRADE_INTERFACE.doSalvage(mapElement.Booty(_loc1_).getValue());
                  removeActiveBooty(_loc2_,_loc1_);
                  return undefined;
               }
            }
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   static function removeActiveBooty(index, booty)
   {
      booty.destroy();
      mActiveBooty.splice(index,1);
   }
   static function getRandomName(monster)
   {
      var _loc1_ = mPirateNames[utils.Utils.getRandomNumber(0,mPirateNames.length,Math.floor)];
      if(monster)
      {
         return mMonsterNames[utils.Utils.getRandomNumber(0,mMonsterNames.length,Math.floor)];
      }
      var _loc2_ = mAdjectives[utils.Utils.getRandomNumber(0,mAdjectives.length,Math.floor)];
      return _loc1_ + " the " + _loc2_;
   }
}
