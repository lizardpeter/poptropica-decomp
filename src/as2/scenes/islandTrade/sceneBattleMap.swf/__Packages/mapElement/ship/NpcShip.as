class mapElement.ship.NpcShip extends mapElement.ship.Ship
{
   static var STATE_IDLE = 0;
   static var STATE_TRAVEL = 1;
   static var STATE_ATTACK = 2;
   static var STATE_RETREAT = 3;
   var mState = mapElement.ship.NpcShip.STATE_IDLE;
   var mStateNames = ["IDLE", "TRAVEL", "ATTACK", "RETREAT"];
   var mAttackCounter = 0;
   var mEscapeCounter = 0;
   var mDoEscape = false;
   var mRetreat = false;
   var mPermenant = false;
   var mAttackRange = null;
   var mHazardZone = false;
   var mInsulted = false;
   static var CANNON_RANGE = 450;
   static var INSULT_RANGE = 300;
   static var MAX_CANNON_FIRE_WAIT = 1.5;
   static var MIN_CANNON_FIRE_WAIT = 0.5;
   static var MINIMUM_PATHFINDING_LEVEL = 9;
   function NpcShip(scope, gridPosition, asset) /*: 6 5 3 4 */
   {
      super(scope, gridPosition, asset);
      this.COLLISION_DAMAGE_FACTOR = 0.35;
      mx.events.EventDispatcher.initialize(this);
      this.mInitialNode = gridPosition.clone();
      this.MINIMUM_TARGET_DISTANCE = 100;
      this.MAXIMUM_TARGET_DISTANCE = 200;
   }
   function destroy()
   {
      this.setState(mapElement.ship.NpcShip.STATE_IDLE);
      super.destroy();
      this.mAttackTarget = null;
      this.mAttackSlot = null;
   }
   function remove()
   {
      this.setState(mapElement.ship.NpcShip.STATE_IDLE);
      super.remove();
   }
   function isMonster()
   {
      return false;
   }
   function getState()
   {
      return this.mState;
   }
   function display(scope)
   {
      var _loc3_ = super.display(scope);
      if(this.mPermenant)
      {
         this.attackShip();
         this.showDamage();
      }
      return _loc3_;
   }
   function hide()
   {
   }
   function setState(state) /*: 4 2 */
   {
      if(this.mState != state)
      {
         this.dispatchEvent({type: "ChangeState", state: this.mStateNames[state]});
      }
      this.mState = state;
   }
   function setData(data)
   {
      super.setData(data);
      this.MAX_VELOCITY = this.mMaxVelocity;
      this.MAX_VELOCITY_HAZARD = this.MAX_VELOCITY * 0.7;
      this.mMaxVelocityNormal = this.MAX_VELOCITY_HAZARD / this.MAX_VELOCITY;
      this.MAX_ROTATION_ACCELERATION = this.ROTATION_ACCELERATION;
      this.MAX_ROTATION_ACCELERATION_HAZARD = this.ROTATION_ACCELERATION * 1.8;
      if(this.getShipID() >= mapElement.ship.NpcShip.MINIMUM_PATHFINDING_LEVEL)
      {
         this.MINIMUM_TARGET_DISTANCE = 0;
         this.MAXIMUM_TARGET_DISTANCE = 75;
      }
   }
   function update()
   {
      super.update();
      if(this.mAssetLoaded)
      {
         if(this.mState == mapElement.ship.NpcShip.STATE_ATTACK && !this.isMonster())
         {
            if(this.mAttackCounter >= this.mAttackWait)
            {
               this.fireAtTarget();
               this.mAttackCounter = 0;
               this.mAttackWait = 31 * utils.Utils.getRandomNumber(mapElement.ship.NpcShip.MIN_CANNON_FIRE_WAIT, mapElement.ship.NpcShip.MAX_CANNON_FIRE_WAIT);
            }
            else
            {
               this.mAttackCounter++;
            }
            if(this.mDoEscape)
            {
               if(!this.mAutoPilot)
               {
                  if(this.mEscapeCounter > 0)
                  {
                     this.mEscapeCounter--;
                     super.accelerate(true);
                  }
                  else
                  {
                     this.mEscapeCounter = 0;
                     super.accelerate(false);
                  }
               }
               else
               {
                  this.setEscapeCounter(false);
               }
            }
         }
      }
   }
   function attackShip(ship, attackSlot)
   {
      if(ship != undefined)
      {
         this.mAttackTarget = ship;
      }
      if(attackSlot == undefined)
      {
         attackSlot = new flash.geom.Point(0, 0);
      }
      this.mAttackSlot = attackSlot;
      this.mAttackCounter = 0;
      this.mAttackWait = 0;
      this.pursueTarget();
      this.setState(mapElement.ship.NpcShip.STATE_ATTACK);
   }
   function stopAttack()
   {
      this.setState(mapElement.ship.NpcShip.STATE_IDLE);
   }
   function setHazardZone(isHazardZone)
   {
      this.mHazardZone = isHazardZone;
      if(isHazardZone)
      {
         if(this.getShipID() >= mapElement.ship.NpcShip.MINIMUM_PATHFINDING_LEVEL)
         {
            this.mMaxVelocity = this.MAX_VELOCITY_HAZARD;
         }
         this.ROTATION_ACCELERATION = this.MAX_ROTATION_ACCELERATION_HAZARD;
      }
      else
      {
         this.mMaxVelocity = this.MAX_VELOCITY;
         this.ROTATION_ACCELERATION = this.MAX_ROTATION_ACCELERATION;
      }
   }
   function pursueTarget()
   {
      if(!this.mAttackTarget.isSinking())
      {
         if(this.allowPathfinding())
         {
            _loc3_ = this.getAttackTargetNode();
            if(!this.mLastTargetGridPosition.equals(_loc3_) && !_loc3_.equals(this.getGridPosition()))
            {
               _loc4_ = MapGrid.getNodeData(_loc3_);
               if(_loc4_.path == 1)
               {
                  this.mLastTargetGridPosition = _loc3_.clone();
                  super.findPathToNode(_loc3_);
               }
               else
               {
                  _loc5_ = MapGrid.getClosestNodeWithinRange(_loc3_, 5);
                  _loc4_ = MapGrid.getNodeData(_loc5_);
                  if(_loc4_.path == 1 && !_loc5_.equals(this.getGridPosition()))
                  {
                     this.mLastTargetGridPosition = _loc3_.clone();
                     super.findPathToNode(_loc5_);
                  }
                  else
                  {
                     trace("NpcShip :: NO POINTS!");
                  }
               }
            }
         }
         else
         {
            if(this.mFollowingPath)
            {
               this.cancelPath();
            }
            super.moveToTarget(this.getAttackTargetSlotPosition());
         }
      }
   }
   function getAttackSlot()
   {
      return this.mAttackSlot;
   }
   function setAttackTarget(ship)
   {
      this.mAttackTarget = ship;
   }
   function getAttackTarget()
   {
      return this.mAttackTarget;
   }
   function setAttackRange(attackRange)
   {
      this.mAttackRange = attackRange;
   }
   function getAttackRange()
   {
      return this.mAttackRange;
   }
   function takeDamage(damage, cannon) /*: 5 4 3 */
   {
      super.takeDamage(damage);
      if(cannon)
      {
         this.setEscapeCounter(true);
      }
      else
      {
         this.setEscapeCounter(false);
      }
   }
   function showDamage(show)
   {
      if(!this.mRetreat)
      {
         super.showDamage(show);
      }
   }
   function isPermenant()
   {
      return this.mPermenant;
   }
   function isRetreating()
   {
      return this.mRetreat;
   }
   function setPermenant(permenant)
   {
      if(permenant == undefined)
      {
         permenant = true;
      }
      this.mPermenant = permenant;
   }
   function retreat()
   {
      this.setState(mapElement.ship.NpcShip.STATE_RETREAT);
      super.showDamage(false);
      this.stopAttack();
      super.moveToTargetNode(new flash.geom.Point(-10, 60));
      this.mRetreat = true;
   }
   function getInitialNode()
   {
      return this.mInitialNode;
   }
   function returnToInitialNode()
   {
      super.moveToTargetNode(this.mInitialNode);
   }
   function setCannonSpecs(range, minWait, maxWait) /*: 4 3 1 2 */
   {
      mapElement.ship.NpcShip.CANNON_RANGE = range;
      mapElement.ship.NpcShip.MIN_CANNON_FIRE_WAIT = minWait;
      mapElement.ship.NpcShip.MAX_CANNON_FIRE_WAIT = maxWait;
   }
   function allowPathfinding()
   {
      var _loc2_ = this.getShipID();
      var _loc5_ = MapGrid.getNodeData(this.getGridPosition());
      if(_loc2_ >= mapElement.ship.NpcShip.MINIMUM_PATHFINDING_LEVEL && !this.isMonster() && _loc5_.path == 1)
      {
         if(this.mHazardZone)
         {
            return true;
         }
         else
         {
            _loc3_ = _loc2_ - 8;
            _loc4_ = utils.Rnd.bool(_loc3_ / 10);
            trace("NpcShip :: Chance for pathfind : " + _loc3_ + " / 10. Level : " + _loc2_ + " doPathfind : " + _loc4_);
            return _loc4_;
         }
      }
      else
      {
         return false;
      }
   }
   function setEscapeCounter(doEscape)
   {
      if(doEscape)
      {
         if(this.mEscapeCounter == 0 && !this.mAutoPilot)
         {
            this.mEscapeCounter = 24;
            this.mDoEscape = true;
         }
      }
      else
      {
         this.mEscapeCounter = 0;
         this.mDoEscape = false;
      }
   }
   function fireAtTarget() /*: 8 */
   {
      if(this.mState == mapElement.ship.NpcShip.STATE_ATTACK && !super.isSinking() && !this.mAttackTarget.isSinking())
      {
         _loc5_ = super.getMapPosition();
         _loc3_ = this.mAttackTarget.getBestTargetPosition();
         _loc4_ = flash.geom.Point.distance(_loc5_, _loc3_);
         if(_loc4_ <= mapElement.ship.NpcShip.CANNON_RANGE)
         {
            super.fire(_loc3_.x, _loc3_.y);
            if(!this.mInsulted && _loc4_ <= mapElement.ship.NpcShip.INSULT_RANGE)
            {
               this.mInsulted = true;
               this.dispatchEvent({type: "EnteredInsultRange", ship: this});
            }
         }
      }
   }
   function getAttackTargetSlotPosition()
   {
      var _loc2_ = this.mAttackTarget.getMapPosition();
      return new flash.geom.Point(_loc2_.x + this.mAttackSlot.x * MapGrid.getNodeWidth(), _loc2_.y + this.mAttackSlot.y * MapGrid.getNodeHeight());
   }
   function getAttackTargetNode()
   {
      var _loc2_ = this.mAttackTarget.getGridPosition();
      return new flash.geom.Point(_loc2_.x + this.mAttackSlot.x, _loc2_.y + this.mAttackSlot.y);
   }
}
