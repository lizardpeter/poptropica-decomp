class mapElement.ship.Ship extends mapElement.MapElement
{
   var COLLISION_DAMAGE;
   var dispatchEvent;
   var getMapPosition;
   var mAccelerate;
   var mAssetLoaded;
   var mAvatarClip;
   var mCannonBallContainer;
   var mCannonTargetDistance;
   var mCannons;
   var mCargo;
   var mContainer;
   var mDeckClip;
   var mGridPosition;
   var mHitClip;
   var mHullClip;
   var mID;
   var mName;
   var mPath;
   var mSails;
   var mScope;
   var mShadowContainer;
   var mShipType;
   var mSmokeContainer;
   var mStatic;
   var mTarget;
   var mTargetMapElement;
   var mTargetNode;
   var mWaveContainer;
   var mWind;
   var setNode;
   var mAssetFrame = 1;
   var mColliding = false;
   var mInWhirlpool = false;
   var mFollowingPath = false;
   var mHuman = false;
   var mAutoPilot = false;
   var mDamageDisplayAsset = "LifeBar";
   var mDamageDisplayClip = null;
   var mDisplayDamage = false;
   var mAutoHeal = false;
   var mMaxDamage = 100;
   var mCannonDamage = 10;
   var mReloadTime = 3000;
   var mInvincible = false;
   var mSinking = false;
   var mRockingTimer = 0;
   var mRippleTimer = 0;
   var mTargetDistanceX = 0;
   var mTargetDistanceY = 0;
   var mRotationVelocity = 0;
   var mRotationAcceleration = 0;
   var mRotation = 0;
   var mTargetRotation = 0;
   var mVelocity = 0;
   var mVelocityX = 0;
   var mVelocityY = 0;
   var mMaxVelocity = 5;
   var mMaxVelocityNormal = 1;
   var mAcceleration = 0;
   var mDamageTaken = 0;
   var mWindEnabled = false;
   var mVelocityRotationFactor = 0;
   var MAX_RELOAD_TIME = 3000;
   var TOTAL_SAILS = 0;
   var TOTAL_CANNONS = 4;
   var NODE_TRAVEL_TIME = 2;
   var COLLISION_DAMAGE_FACTOR = 1;
   var COLLISION_DAMPENING = 0.85;
   var FASTEST_SHIP_VELOCITY = 5.2;
   var VELOCITY_DAMPENING = 0.95;
   var GRAVITY = -0.4;
   var ACCELERATION = 0.1;
   var ROTATION_ACCELERATION = 0.2;
   var MINIMUM_TARGET_DISTANCE = 100;
   var MAXIMUM_TARGET_DISTANCE = 200;
   var DEBUG_MODE = true;
   var ROTATION_DAMPENING = 0.9;
   var BALL_WIND_DAMPENING = 0.2;
   var SHIP_WIND_DAMPENING = 1;
   var SMOKE_WIND_DAMPENING = 1.2;
   function Ship(scope, gridPosition, asset)
   {
      super(scope,gridPosition,asset);
      mx.events.EventDispatcher.initialize(this);
      this.mTarget = new flash.geom.Point(0,0);
      this.mWind = new flash.geom.Point(0,0);
      this.createCannonSlots();
      this.COLLISION_DAMAGE = 2;
      this.mStatic = false;
   }
   function destroy()
   {
      super.destroy();
      caurina.transitions.Tweener.removeTweens(this.mDamageDisplayClip);
      this.mDamageDisplayClip.removeMovieClip();
      this.mDamageDisplayClip = null;
      this.mContainer.removeMovieClip();
      this.mContainer = null;
      this.mAvatarClip = null;
      this.mDeckClip = null;
      this.mHullClip = null;
      this.mSails = new Array();
   }
   function remove()
   {
      this.reset();
      this.mContainer.removeMovieClip();
      this.mContainer = null;
      caurina.transitions.Tweener.removeTweens(this.mDamageDisplayClip);
      this.mDamageDisplayClip.removeMovieClip();
      this.mDamageDisplayClip = null;
   }
   function toString()
   {
      return this.mName;
   }
   function toggleDebug()
   {
      this.DEBUG_MODE = !this.DEBUG_MODE;
      if(this.DEBUG_MODE)
      {
         this.mContainer.debug._visible = true;
         this.mContainer.debug.text = "";
         this.mContainer.debug.text += "MAX V : " + this.mMaxVelocity;
         this.mContainer.debug.text += "\nRLD : " + this.mReloadTime;
         this.mContainer.debug.text += "\nc DMG : " + this.mCannonDamage;
         this.mContainer.debug.text += "\nARM : " + this.mMaxDamage;
         this.mContainer.debug.text += "\nCAN : " + this.TOTAL_CANNONS;
      }
      else
      {
         this.mContainer.debug.text = "";
         this.mContainer.debug._visible = false;
      }
   }
   function setDataDebug(data)
   {
      this.mMaxVelocity = data.maxVelocity;
      this.mMaxVelocityNormal = this.mMaxVelocity / this.FASTEST_SHIP_VELOCITY;
      this.ACCELERATION = data.acceleration;
      this.mReloadTime = data.reloadTime;
      this.TOTAL_CANNONS = data.totalCannons;
      this.mCannonDamage = data.cannonDamage;
      this.mMaxDamage = data.maxDamage;
      this.mAutoHeal = data.autoHeal;
      this.mVelocityRotationFactor = data.velocityRotationFactor;
      if(this.DEBUG_MODE)
      {
         this.mContainer.debug.text = "";
         this.mContainer.debug.text += "MAX V : " + this.mMaxVelocity;
         this.mContainer.debug.text += "\nRLD : " + this.mReloadTime;
         this.mContainer.debug.text += "\nc DMG : " + this.mCannonDamage;
         this.mContainer.debug.text += "\nARM : " + this.mMaxDamage;
         this.mContainer.debug.text += "\nCAN : " + this.TOTAL_CANNONS;
      }
      this.createCannonSlots();
   }
   function setData(data)
   {
      if(data.sailSpeed != undefined)
      {
         this.mMaxVelocity = data.sailSpeed / 2.5;
         this.mMaxVelocityNormal = this.mMaxVelocity / this.FASTEST_SHIP_VELOCITY;
      }
      if(data.fireSpeed != undefined)
      {
         this.mReloadTime = data.fireSpeed * 1000;
      }
      if(data.cannons != undefined)
      {
         this.TOTAL_CANNONS = data.cannons;
      }
      if(data.life != undefined)
      {
         this.mMaxDamage = data.life;
      }
      if(data.sType != undefined)
      {
         this.mShipType = data.sType;
      }
      if(data.name != undefined)
      {
         this.mName = data.name;
      }
      if(data.cargos != undefined)
      {
         this.mCargo = data.cargos;
      }
      if(data.cannonDamage != undefined)
      {
         this.mCannonDamage = data.cannonDamage;
      }
      if(data.acceleration != undefined)
      {
         this.ACCELERATION = data.acceleration;
      }
      if(data.velocityRotationFactor != undefined)
      {
         this.mVelocityRotationFactor = data.velocityRotationFactor;
      }
      if(data.autoHeal != undefined)
      {
         this.mAutoHeal = data.autoHeal;
      }
      if(this.mShipType.id != undefined)
      {
         this.mAssetFrame = this.mShipType.id + 1;
      }
      else if(data.id != undefined)
      {
         this.mAssetFrame = data.id + 1;
      }
      else
      {
         this.mAssetFrame = utils.Utils.getRandomNumber(0,5,Math.ceil);
      }
      if(this.mAssetFrame == 7)
      {
         this.setCollisionDamageFactor(0.5);
      }
      if(this.mAssetLoaded)
      {
         this.updateAsset(this.mContainer);
      }
      this.createCannonSlots();
   }
   function getData()
   {
      var _loc2_ = new Object();
      _loc2_.maxVelocity = this.mMaxVelocity;
      _loc2_.acceleration = this.ACCELERATION;
      _loc2_.reloadTime = this.mReloadTime;
      _loc2_.totalCannons = this.TOTAL_CANNONS;
      _loc2_.cannonDamage = this.mCannonDamage;
      _loc2_.maxDamage = this.mMaxDamage;
      _loc2_.autoHeal = this.mAutoHeal;
      _loc2_.velocityRotationFactor = this.mVelocityRotationFactor;
      return _loc2_;
   }
   function display(scope)
   {
      if(scope == undefined)
      {
         scope = this.mScope;
      }
      var _loc4_ = super.displayExternalAsset(scope);
      this.mAssetLoaded = false;
      this.createContainers(scope);
      return _loc4_;
   }
   function reset()
   {
      this.mAutoPilot = false;
      this.mSinking = false;
      this.mFollowingPath = false;
      this.mVelocity = 0;
      this.mVelocityX = 0;
      this.mVelocityY = 0;
      this.mContainer._rotation = 0;
      this.mRotation = 0;
      this.mDamageTaken = 0;
      this.showDamage(false);
      this.mColliding = false;
      this.mInWhirlpool = false;
      this.mAccelerate = false;
      this.mPath = new Array();
      this.mTarget = new flash.geom.Point(0,0);
      this.mWind = new flash.geom.Point(0,0);
      this.mAvatarClip._alpha = 100;
      this.mHullClip._alpha = 100;
      this.mDeckClip._alpha = 100;
      if(this.mContainer.hit)
      {
         this.mContainer.hit._visible = true;
      }
      var _loc2_ = 0;
      while(_loc2_ <= this.TOTAL_SAILS)
      {
         this.mSails[_loc2_]._alpha = 100;
         _loc2_ = _loc2_ + 1;
      }
   }
   function moveToTarget(target, mapElement)
   {
      this.mAutoPilot = true;
      this.mTarget = target;
      if(mapElement)
      {
         this.mTargetMapElement = mapElement;
      }
   }
   function moveToTargetNode(node)
   {
      this.mAutoPilot = true;
      this.mTargetNode = node;
      this.mTarget = MapGrid.getNodePosition(this.mTargetNode.x,this.mTargetNode.y);
   }
   function setTarget(x, y)
   {
      this.mTarget.x = x;
      this.mTarget.y = y;
   }
   function isAccelerating()
   {
      return this.mAccelerate;
   }
   function accelerate(doAccelerate)
   {
      this.mAccelerate = doAccelerate;
   }
   function update()
   {
      var _loc3_;
      var _loc2_;
      if(this.mAssetLoaded)
      {
         if(this.mAutoPilot)
         {
            _loc3_ = this.getMapPosition();
            _loc2_ = flash.geom.Point.distance(_loc3_,this.mTarget);
            if(_loc2_ < this.MINIMUM_TARGET_DISTANCE || _loc2_ > this.MAXIMUM_TARGET_DISTANCE || !this.isHuman() && this.mInWhirlpool)
            {
               this.accelerate(true);
            }
            else
            {
               this.accelerate(false);
               this.reachedTarget();
            }
         }
         this.updateGraphics();
         this.mColliding = false;
         this.mInWhirlpool = false;
         if(this.mDamageDisplayClip != null)
         {
            this.mDamageDisplayClip._x = this.mContainer._x;
            this.mDamageDisplayClip._y = this.mContainer._y - 55;
         }
         if(this.mDamageTaken > this.mMaxDamage * 0.5 && Math.random() < 0.5)
         {
            this.createFlames();
         }
         if(this.mAutoHeal && !this.isSinking())
         {
            if(this.mDamageTaken > 0)
            {
               this.takeDamage(-0.05);
            }
            if(this.mDamageTaken < 0)
            {
               this.mDamageTaken = 0;
            }
         }
      }
   }
   function setName(name)
   {
      this.mName = name;
   }
   function getName()
   {
      return this.mName;
   }
   function getHitClip()
   {
      return this.mHitClip;
   }
   function isHuman()
   {
      return this.mHuman;
   }
   function isSinking()
   {
      return this.mSinking;
   }
   function setHuman(human)
   {
      if(human == undefined)
      {
         human = true;
      }
      this.mHuman = human;
   }
   function getSpeedComponents()
   {
      return new flash.geom.Point(this.mVelocityX,this.mVelocityY);
   }
   function setSpeed(speed)
   {
      this.mVelocity = speed;
   }
   function getSpeed()
   {
      return this.mVelocity;
   }
   function getCargo()
   {
      return this.mCargo;
   }
   function setID(id)
   {
      this.mID = id;
   }
   function getID()
   {
      return this.mID;
   }
   function getShipID()
   {
      return this.mAssetFrame - 1;
   }
   function setCannonNumber(cannons)
   {
      this.TOTAL_CANNONS = cannons;
   }
   function getCannonDamage()
   {
      return this.mCannonDamage;
   }
   function getGridPosition()
   {
      var _loc2_ = this.getMapPosition();
      if(_loc2_.x == undefined || _loc2_.y == undefined)
      {
         return this.mGridPosition;
      }
      return MapGrid.getNodeFromPosition(_loc2_.x,_loc2_.y);
   }
   function getBestTargetPosition()
   {
      var _loc3_ = this.getMapPosition();
      var _loc2_ = 3.141592653589793 * this.mRotation / 180;
      var _loc4_ = 86;
      var _loc6_ = (- this.mVelocity * _loc4_) * Math.cos(_loc2_);
      var _loc5_ = (- this.mVelocity * _loc4_) * Math.sin(_loc2_);
      return new flash.geom.Point(_loc3_.x + _loc6_,_loc3_.y + _loc5_);
   }
   function findPathToNode(node)
   {
      this.mPath = MapGrid.findPathToNode(this.getGridPosition(),node);
      this.mPath.shift();
      if(this.mPath != null && this.mPath.length > 0)
      {
         this.mFollowingPath = true;
         this.continuePath();
      }
      else
      {
         trace("Ship :: ERROR : No Path between : " + this.getGridPosition() + " and : " + node);
      }
   }
   function continuePath()
   {
      var _loc2_;
      if(this.mPath.length > 0)
      {
         _loc2_ = this.mPath.shift();
         this.mTargetNode = new flash.geom.Point(_loc2_[1],_loc2_[0]);
         this.moveToNode(this.mTargetNode.x,this.mTargetNode.y);
         this.setNode(this.mTargetNode);
      }
      else
      {
         this.reachedTargetNode();
      }
   }
   function reachedTargetNode()
   {
      this.cancelPath();
      this.dispatchEvent({type:"ReachedTargetNode",ship:this});
   }
   function cancelPath()
   {
      this.mPath = new Array();
      this.mFollowingPath = false;
      this.setNode(this.mTargetNode);
   }
   function moveToNode(nodeX, nodeY, useCenter)
   {
      var _loc2_ = MapGrid.getNodePosition(nodeX,nodeY);
      if(useCenter)
      {
         this.setTarget(_loc2_.x + MapGrid.getNodeWidth() * 0.5,_loc2_.y + MapGrid.getNodeHeight() * 0.5);
      }
      else
      {
         this.setTarget(_loc2_.x,_loc2_.y);
      }
      this.mAutoPilot = true;
   }
   function checkHits(element)
   {
      if(!this.mAssetLoaded || this.isSinking())
      {
         return false;
      }
      var _loc2_ = element.getHitClip();
      if(_loc2_._visible)
      {
         if(CollisionDetection.checkForCollision(_loc2_,this.mHitClip,element.getCollisionAlphaThreshold()))
         {
            this.reactToCollision(element,false,element.getCollisionType());
            return true;
         }
      }
      return false;
   }
   function checkHitsBetweenShips(targetShip)
   {
      var _loc3_;
      if(!this.isSinking() && !targetShip.isSinking())
      {
         _loc3_ = targetShip.getHitClip();
         if(CollisionDetection.checkForCollision(_loc3_,this.mHitClip,0))
         {
            this.reactToCollision(targetShip,true);
            targetShip.reactToCollision(this,true);
         }
      }
   }
   function reactToCollision(collidingElement, isShip, type)
   {
      if(type == undefined)
      {
         type = "solid";
      }
      var _loc2_ = collidingElement.getClip();
      var _loc7_ = _loc2_._x;
      var _loc5_ = _loc2_._y;
      var _loc3_ = collidingElement.getCollisionDamage();
      var _loc6_ = 1;
      if(!this.isHuman() && !isShip)
      {
         _loc3_ *= 0.2;
      }
      if(!isShip)
      {
         _loc7_ = _loc2_._x + _loc2_._width * 0.5;
         _loc5_ = _loc2_._y + _loc2_._height * 0.5;
      }
      var _loc13_;
      var _loc12_;
      var _loc4_;
      var _loc10_;
      var _loc11_;
      var _loc14_;
      var _loc9_;
      if(type == "solid")
      {
         this.mVelocity *= this.COLLISION_DAMPENING;
         this.mColliding = true;
         if(_loc7_ > this.mContainer._x)
         {
            this.mContainer._x -= _loc6_;
         }
         else
         {
            this.mContainer._x += _loc6_;
         }
         if(_loc5_ > this.mContainer._y)
         {
            this.mContainer._y -= _loc6_;
         }
         else
         {
            this.mContainer._y += _loc6_;
         }
      }
      else if(type == "pull")
      {
         _loc13_ = this.mContainer._x - _loc7_;
         _loc12_ = this.mContainer._y - _loc5_;
         _loc4_ = 0.15 * this.mMaxVelocityNormal;
         _loc10_ = new flash.geom.Point(_loc7_,_loc5_);
         _loc11_ = new flash.geom.Point(this.mContainer._x,this.mContainer._y);
         _loc14_ = flash.geom.Point.distance(_loc10_,_loc11_);
         _loc9_ = Math.abs(_loc2_._width * 0.5 - _loc14_) / (_loc2_._width * 0.5);
         if(!this.isHuman())
         {
            _loc4_ *= 0.5;
         }
         this.mInWhirlpool = true;
         _loc3_ *= _loc9_;
         _loc4_ *= _loc9_;
         this.mContainer._x -= _loc13_ * _loc4_;
         this.mContainer._y -= _loc12_ * _loc4_;
      }
      else if(type == "nonsolid")
      {
         if(this.mVelocity > this.mMaxVelocity * 0.7)
         {
            this.mVelocity = this.mMaxVelocity * 0.7;
         }
      }
      if(_loc3_ > 0 && this.COLLISION_DAMAGE_FACTOR > 0)
      {
         this.takeDamage(_loc3_ * this.COLLISION_DAMAGE_FACTOR,false);
      }
   }
   function fire(targetX, targetY)
   {
      var _loc2_ = this.fireAvailableCannon();
      if(_loc2_ > -1)
      {
         this.fireCannon(targetX,targetY);
      }
      return _loc2_;
   }
   function showDamage(show)
   {
      if(show == undefined)
      {
         show = true;
      }
      var _loc3_;
      if(show)
      {
         if(this.mDamageDisplayClip == null)
         {
            _loc3_ = this.mCannonBallContainer.getNextHighestDepth();
            this.mDamageDisplayClip = this.mCannonBallContainer.attachMovie(this.mDamageDisplayAsset,"damageBar" + _loc3_,_loc3_);
            this.mDamageDisplayClip._alpha = 0;
            this.mDamageDisplayClip._width = this.mMaxDamage;
         }
         if(this.mDamageDisplayClip._alpha == 0)
         {
            caurina.transitions.Tweener.addTween(this.mDamageDisplayClip,{_alpha:100,time:0.75});
         }
      }
      else
      {
         caurina.transitions.Tweener.addTween(this.mDamageDisplayClip,{_alpha:0,time:0.75,onComplete:mx.utils.Delegate.create(this,this.removeDamageDisplay)});
      }
      var _loc4_ = (this.mMaxDamage - this.mDamageTaken) / this.mMaxDamage * 100;
      caurina.transitions.Tweener.addTween(this.mDamageDisplayClip.current,{_xscale:_loc4_,time:0.5});
      this.mDisplayDamage = show;
   }
   function setWind(wind)
   {
      this.mWind = wind;
      if(wind.x != 0 || wind.y != 0)
      {
         this.mWindEnabled = true;
      }
   }
   function setWaveContainer(container)
   {
      this.mWaveContainer = container;
   }
   function setCollisionDamageFactor(damageFactor)
   {
      this.COLLISION_DAMAGE_FACTOR = damageFactor;
   }
   function setTargetRange(min, max)
   {
      this.MINIMUM_TARGET_DISTANCE = min;
      this.MAXIMUM_TARGET_DISTANCE = max;
   }
   function setInvincible(invincible)
   {
      if(invincible == undefined)
      {
         invincible = true;
      }
      this.mInvincible = invincible;
   }
   function setCannonBallContainer(container)
   {
      this.mCannonBallContainer = container;
   }
   function clearTarget()
   {
      this.mAutoPilot = false;
      this.mTargetMapElement = null;
   }
   function removeDamageDisplay()
   {
      if(!this.mDisplayDamage)
      {
         this.mDamageDisplayClip.removeMovieClip();
         this.mDamageDisplayClip = null;
      }
   }
   function reloadCannon(index)
   {
      this.mCannons[index] = false;
   }
   function fireAvailableCannon()
   {
      var n = 0;
      var _loc3_;
      while(n < this.TOTAL_CANNONS)
      {
         if(this.mCannons[n] == false)
         {
            this.mCannons[n] = true;
            _loc3_ = function()
            {
               this.reloadCannon(n);
            };
            _global.setTimeout(mx.utils.Delegate.create(this,_loc3_),this.mReloadTime);
            return n;
         }
         n++;
      }
      return -1;
   }
   function createCannonSlots()
   {
      this.mCannons = new Array();
      var _loc2_ = 0;
      while(_loc2_ < this.TOTAL_CANNONS)
      {
         this.mCannons[_loc2_] = false;
         _loc2_ = _loc2_ + 1;
      }
   }
   function fireCannon(targetX, targetY)
   {
      var _loc4_ = this.mTargetDistanceX;
      var _loc3_ = this.mTargetDistanceY;
      if(targetX != undefined && targetY != undefined)
      {
         _loc4_ = targetX - this.mContainer._x;
         _loc3_ = targetY - this.mContainer._y;
      }
      this.makeSmoke(_loc4_,_loc3_);
      var _loc5_ = this.mCannonBallContainer.getNextHighestDepth();
      var ball = this.mCannonBallContainer.attachMovie("Ball","ball" + _loc5_,_loc5_);
      ball._x = this.mContainer._x;
      ball._y = this.mContainer._y;
      ball._z = 0;
      this.mCannonTargetDistance = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      ball.vz = this.mCannonTargetDistance / 35 + 7;
      ball.tf = -2 * ball.vz / this.GRAVITY;
      ball.vx = _loc4_ / ball.tf;
      ball.vy = _loc3_ / ball.tf;
      var _loc6_ = this.mShadowContainer.getNextHighestDepth();
      var _loc2_ = this.mShadowContainer.attachMovie("Ball","ball" + _loc6_,_loc6_);
      ball.shad = _loc2_;
      _loc2_._x = ball._x;
      _loc2_._y = ball._y;
      var _loc7_ = new Color(_loc2_);
      _loc7_.setRGB(0);
      _loc2_._alpha = 7;
      _loc2_._xscale = _loc2_._yscale = 130;
      var _loc8_ = function()
      {
         this.moveBall(ball);
      };
      ball.onEnterFrame = mx.utils.Delegate.create(this,_loc8_);
   }
   function createContainers(scope)
   {
      var _loc3_ = scope.getNextHighestDepth();
      this.mSmokeContainer = scope.createEmptyMovieClip("cannonSmoke" + _loc3_,scope.getNextHighestDepth());
      this.mShadowContainer = scope.createEmptyMovieClip("cannonShadow" + _loc3_,scope.getNextHighestDepth());
   }
   function updateAsset(clip)
   {
      clip.avatar.stop();
      clip.avatar.gotoAndStop(this.mAssetFrame);
      this.mAvatarClip = this.mHitClip = clip.avatar;
      if(clip.hit)
      {
         clip.hit.gotoAndStop(this.mAssetFrame);
         if(clip.hit._width > 0 && clip.hit._height > 0)
         {
            this.mHitClip = clip.hit;
         }
      }
      clip.avatar.deck.bx = clip.avatar.deck._x;
      var _loc2_;
      this.mDeckClip = clip.avatar.deck;
      this.mHullClip = clip.avatar.hull;
      this.mSails = new Array();
      for(var _loc4_ in this.mAvatarClip)
      {
         _loc2_ = this.mAvatarClip[_loc4_];
         if(typeof _loc2_ == "movieclip" && String(_loc2_._name).substring(0,4) == "sail")
         {
            _loc2_.bx = _loc2_._x;
            this.mSails.push(_loc2_);
         }
      }
      this.mSails.sort();
      this.TOTAL_SAILS = this.mSails.length;
   }
   function assetLoadComplete(clip)
   {
      trace("Ship :: assetLoadComplete : " + clip);
      this.updateAsset(clip);
      this.mAssetLoaded = true;
      this.mContainer.debug._visible = false;
   }
   function reachedTarget()
   {
      if(this.mFollowingPath)
      {
         this.continuePath();
      }
      else
      {
         this.dispatchEvent({type:"ReachedTarget",ship:this,mapElement:this.mTargetMapElement});
         this.clearTarget();
      }
   }
   function updateSailPosition(rockingTimer)
   {
      var _loc2_;
      var _loc3_ = 0;
      while(_loc3_ <= this.TOTAL_SAILS)
      {
         _loc2_ = this.mSails[_loc3_];
         _loc2_._xscale = 80 + 20 * Math.sin(rockingTimer);
         if(_loc2_.sailTop)
         {
            _loc2_.sailTop._xscale = 300 - 2 * _loc2_._xscale;
         }
         _loc2_._x = _loc2_.bx + 6 * Math.sin(rockingTimer);
         _loc3_ = _loc3_ + 1;
      }
   }
   function updateDeckPosition(rockingTimer)
   {
      this.mDeckClip._xscale = 100 - Math.abs(3 * Math.sin(rockingTimer));
      this.mDeckClip._x = this.mDeckClip.bx + 3 * Math.sin(rockingTimer);
   }
   function updateGraphics(lockDistance, velocityFactor)
   {
      var _loc2_;
      if(this.mSinking)
      {
         if(this.mContainer.hit)
         {
            this.mContainer.hit._visible = false;
         }
         if(this.mHullClip._alpha == 100)
         {
            this.dispatchEvent({type:"ShipSinking",ship:this});
         }
         if(Math.random() < 0.5)
         {
            this.createBubble();
         }
         this.mHullClip._alpha -= 2;
         if(this.mHullClip._alpha < 50)
         {
            this.mDeckClip._alpha -= 2;
         }
         if(this.mDeckClip._alpha < 10)
         {
            _loc2_ = 0;
            while(_loc2_ <= this.TOTAL_SAILS)
            {
               this.mSails[_loc2_]._alpha -= 2;
               _loc2_ = _loc2_ + 1;
            }
         }
         if(this.mSails[0]._alpha <= 0)
         {
            this.dispatchEvent({type:"ShipDestroyed",ship:this});
         }
      }
      this.mRockingTimer += this.mVelocity / 60 + 0.1;
      this.updateDeckPosition(this.mRockingTimer);
      this.updateSailPosition(this.mRockingTimer);
      if(!lockDistance)
      {
         this.mTargetDistanceX = this.mTarget.x - this.mContainer._x;
         this.mTargetDistanceY = this.mTarget.y - this.mContainer._y;
      }
      if(this.mAccelerate && !this.mColliding)
      {
         this.mAcceleration = this.ACCELERATION;
         this.mVelocity += this.mAcceleration;
      }
      else
      {
         this.mAcceleration = 0;
         this.mVelocity *= this.VELOCITY_DAMPENING;
      }
      if(this.mVelocity > this.mMaxVelocity)
      {
         this.mVelocity = this.mMaxVelocity;
      }
      var _loc3_ = Math.atan(this.mTargetDistanceY / this.mTargetDistanceX);
      if(this.mTargetDistanceX >= 0)
      {
         _loc3_ += 3.141592653589793;
      }
      this.mTargetRotation = 180 * _loc3_ / 3.141592653589793;
      var _loc4_ = this.mTargetRotation - this.mRotation;
      if(_loc4_ < -180)
      {
         this.mRotation -= 360;
      }
      else if(_loc4_ > 180)
      {
         this.mRotation += 360;
      }
      _loc4_ = this.mTargetRotation - this.mRotation;
      if(_loc4_ < -5)
      {
         this.mRotationAcceleration = - (this.mVelocity * this.mVelocityRotationFactor + this.ROTATION_ACCELERATION);
      }
      else if(_loc4_ > 5)
      {
         this.mRotationAcceleration = this.mVelocity * this.mVelocityRotationFactor + this.ROTATION_ACCELERATION;
      }
      else
      {
         this.mRotationAcceleration = 0;
      }
      this.mRotationVelocity += this.mRotationAcceleration;
      this.mRotationVelocity *= this.ROTATION_DAMPENING;
      this.mRotation += this.mRotationVelocity;
      _loc3_ = 3.141592653589793 * this.mRotation / 180;
      this.mVelocityX = (- this.mVelocity) * Math.cos(_loc3_);
      this.mVelocityY = (- this.mVelocity) * Math.sin(_loc3_);
      if(velocityFactor != undefined)
      {
         this.mVelocityX = (- this.mVelocity * velocityFactor) * Math.cos(_loc3_);
         this.mVelocityY = (- this.mVelocity * velocityFactor) * Math.sin(_loc3_);
      }
      else
      {
         this.mVelocityX = (- this.mVelocity) * Math.cos(_loc3_);
         this.mVelocityY = (- this.mVelocity) * Math.sin(_loc3_);
      }
      var _loc5_;
      if(this.mWindEnabled)
      {
         if(this.mAccelerate && !this.mColliding)
         {
            _loc5_ = this.mVelocity / this.mMaxVelocity;
            this.mVelocityX += this.mWind.x * this.SHIP_WIND_DAMPENING * _loc5_;
            this.mVelocityY += this.mWind.y * this.SHIP_WIND_DAMPENING * _loc5_;
         }
      }
      if(!this.mSinking)
      {
         this.mContainer._x += this.mVelocityX;
         this.mContainer._y += this.mVelocityY;
         this.mContainer._rotation = this.mRotation;
         if(this.DEBUG_MODE)
         {
            this.mContainer.debug._rotation = - this.mRotation;
         }
      }
      this.mRippleTimer += 0.1;
      if(this.mRippleTimer > 0.2 * (5.2 - this.mVelocity) + 0.5)
      {
         this.mRippleTimer = 0;
         this.addRipple();
      }
   }
   function moveBall(clip)
   {
      clip.vz += this.GRAVITY;
      if(this.mWindEnabled)
      {
         clip._x += clip.vx + this.mWind.x * this.BALL_WIND_DAMPENING;
         clip._y += clip.vy + this.mWind.y * this.BALL_WIND_DAMPENING;
      }
      else
      {
         clip._x += clip.vx;
         clip._y += clip.vy;
      }
      clip._z += clip.vz;
      clip._xscale = clip._yscale = 100 + clip._z * 0.7;
      clip.shad._x = clip._x - clip._z / 3;
      clip.shad._y = clip._y + clip._z / 3;
      if(clip._z < 0)
      {
         this.dispatchEvent({type:"CheckCannonTarget",clip:clip,ship:this});
      }
   }
   function cannonBallHit(ship, clip)
   {
      this.makeExplosion(clip._x,clip._y);
      this.takeDamage(ship.getCannonDamage(),true);
      delete clip.onEnterFrame;
      clip.shad.removeMovieClip();
      clip.removeMovieClip();
   }
   function cannonBallMissed(clip)
   {
      this.makeSplash(clip._x,clip._y);
      delete clip.onEnterFrame;
      clip.shad.removeMovieClip();
      clip.removeMovieClip();
   }
   function takeDamage(damage, cannon)
   {
      this.mDamageTaken += damage;
      if(this.mDamageTaken >= this.mMaxDamage)
      {
         this.dispatchEvent({type:"MaximumDamageTaken",ship:this});
         if(!this.mInvincible)
         {
            this.mDamageTaken = this.mMaxDamage;
            this.showDamage(false);
            this.sinkShip();
            return undefined;
         }
         this.mDamageTaken = this.mMaxDamage * 0.4;
      }
      if(this.mDisplayDamage)
      {
         this.showDamage();
      }
      if(damage > 0)
      {
         this.createFlames();
      }
   }
   function sinkShip()
   {
      this.mSinking = true;
   }
   function createSplash(px, py)
   {
      var _loc2_ = this.mSmokeContainer.getNextHighestDepth();
      var splash = this.mSmokeContainer.attachMovie("Splash","splash" + _loc2_,_loc2_);
      splash._x = px;
      splash._y = py;
      splash._rotation = Math.random() * 360;
      splash._xscale = splash._yscale = Math.random() * 100 + 50;
      splash.vx = Math.random() * 10 - 5;
      splash.vy = Math.random() * 10 - 5;
      var _loc3_ = function()
      {
         this.moveSmoke(splash);
      };
      splash.onEnterFrame = mx.utils.Delegate.create(this,_loc3_);
   }
   function createRippleCircle(index, px, py)
   {
      var _loc2_ = this.mWaveContainer.getNextHighestDepth();
      var ripple = this.mWaveContainer.attachMovie("RippleCircle","ripple" + _loc2_,_loc2_);
      ripple._x = px;
      ripple._y = py;
      ripple._xscale = ripple._yscale = 100 - index * 40;
      var _loc3_ = function()
      {
         this.moveRipple(ripple);
      };
      ripple.onEnterFrame = mx.utils.Delegate.create(this,_loc3_);
   }
   function makeSplash(px, py)
   {
      var _loc3_ = 1;
      while(_loc3_ <= 10)
      {
         this.createSplash(px,py);
         _loc3_ = _loc3_ + 1;
      }
      var _loc2_ = 1;
      while(_loc2_ <= 3)
      {
         this.createRippleCircle(_loc2_,px,py);
         _loc2_ = _loc2_ + 1;
      }
   }
   function addRipple()
   {
      var _loc2_ = this.mWaveContainer.getNextHighestDepth();
      var ripple = this.mWaveContainer.attachMovie("Ripple","ripple" + _loc2_,_loc2_);
      ripple._x = this.mContainer._x;
      ripple._y = this.mContainer._y;
      if(this.mContainer.rippleSize)
      {
         ripple._width = this.mContainer.rippleSize._width;
         ripple._height = this.mContainer.rippleSize._height;
      }
      else
      {
         ripple._width = this.mAvatarClip.rippleSize._width;
         ripple._height = this.mAvatarClip.rippleSize._height;
      }
      ripple._rotation = this.mContainer._rotation;
      var _loc3_ = function()
      {
         this.moveRipple(ripple);
      };
      ripple.onEnterFrame = mx.utils.Delegate.create(this,_loc3_);
   }
   function moveRipple(clip)
   {
      clip._xscale += 3;
      clip._yscale += 3;
      clip._alpha -= 2;
      if(clip._alpha <= 0)
      {
         delete clip.onEnterFrame;
         clip.removeMovieClip();
      }
   }
   function makeSmoke(targetDistanceX, targetDistanceY)
   {
      var _loc2_ = 1;
      while(_loc2_ <= 6)
      {
         this.createSmoke(targetDistanceX,targetDistanceY);
         _loc2_ = _loc2_ + 1;
      }
   }
   function createSmoke(targetDistanceX, targetDistanceY)
   {
      var _loc2_ = this.mSmokeContainer.getNextHighestDepth();
      var smoke = this.mSmokeContainer.attachMovie("Smoke","smoke" + _loc2_,_loc2_);
      smoke._x = this.mContainer._x;
      smoke._y = this.mContainer._y;
      smoke._rotation = Math.random() * 360;
      smoke._xscale = smoke._yscale = Math.random() * 100 + 50;
      smoke.vx = targetDistanceX / 20 + Math.random() * 10 - 5;
      smoke.vy = targetDistanceY / 20 + Math.random() * 10 - 5;
      var _loc3_ = function()
      {
         this.moveSmoke(smoke);
      };
      smoke.onEnterFrame = mx.utils.Delegate.create(this,_loc3_);
   }
   function moveSmoke(clip)
   {
      clip.vx *= 0.7;
      clip.vy *= 0.7;
      clip._x += clip.vx;
      clip._y += clip.vy;
      clip._xscale = clip._yscale -= 5;
      if(clip._xscale < 5)
      {
         delete clip.onEnterFrame;
         clip.removeMovieClip();
      }
   }
   function createBubble()
   {
      var _loc2_ = this.mWaveContainer.getNextHighestDepth();
      var bubble = this.mWaveContainer.attachMovie("Bubble","bubble" + _loc2_,_loc2_);
      bubble._x = this.mContainer._x + Math.random() * 50 - 25;
      bubble._y = this.mContainer._y + Math.random() * 50 - 25;
      bubble._xscale = bubble._yscale = 0;
      var _loc3_ = function()
      {
         this.moveBubble(bubble);
      };
      bubble.onEnterFrame = mx.utils.Delegate.create(this,_loc3_);
   }
   function moveBubble(clip)
   {
      clip._xscale = clip._yscale += 5;
      if(clip._xscale > 120)
      {
         delete clip.onEnterFrame;
         clip.removeMovieClip();
      }
   }
   function makeExplosion(px, py)
   {
      var _loc2_ = 1;
      while(_loc2_ <= 6)
      {
         this.createExplosion(px,py);
         _loc2_ = _loc2_ + 1;
      }
      _loc2_ = 1;
      while(_loc2_ <= 6)
      {
         this.createShards(px,py);
         _loc2_ = _loc2_ + 1;
      }
   }
   function createExplosion(px, py)
   {
      var _loc2_ = this.mSmokeContainer.getNextHighestDepth();
      var explosion = this.mSmokeContainer.attachMovie("Flame","explosion" + _loc2_,_loc2_);
      explosion._x = px;
      explosion._y = py;
      explosion._rotation = Math.random() * 360;
      explosion._xscale = explosion._yscale = Math.random() * 100 + 50;
      explosion.vx = Math.random() * 10 - 5;
      explosion.vy = Math.random() * 10 - 5;
      var _loc3_ = function()
      {
         this.moveExplosion(explosion);
      };
      explosion.onEnterFrame = mx.utils.Delegate.create(this,_loc3_);
   }
   function moveExplosion(clip)
   {
      clip.vx *= 0.7;
      clip.vy *= 0.7;
      clip._x += clip.vx;
      clip._y += clip.vy;
      clip._xscale = clip._yscale -= 5;
      if(clip._xscale < 5)
      {
         delete clip.onEnterFrame;
         clip.removeMovieClip();
      }
   }
   function createShards(px, py)
   {
      var _loc2_ = this.mSmokeContainer.getNextHighestDepth();
      var shard = this.mSmokeContainer.attachMovie("Shard","shard" + _loc2_,_loc2_);
      shard._x = px;
      shard._y = py;
      shard._rotation = Math.random() * 360;
      shard.spin = Math.random() * 40 - 20;
      shard._xscale = shard._yscale = Math.random() * 50 + 75;
      shard.vx = Math.random() * 10 - 5;
      shard.vy = Math.random() * 10 - 5;
      var _loc3_ = function()
      {
         this.moveShard(shard);
      };
      shard.onEnterFrame = mx.utils.Delegate.create(this,_loc3_);
   }
   function moveShard(clip)
   {
      clip._x += clip.vx;
      clip._y += clip.vy;
      clip._rotation += clip.spin;
      clip._xscale = clip._yscale -= 10;
      if(clip._xscale < 5)
      {
         delete clip.onEnterFrame;
         clip.removeMovieClip();
      }
   }
   function createFlames()
   {
      var _loc2_ = this.mSmokeContainer.getNextHighestDepth();
      var flame = this.mSmokeContainer.attachMovie("Flame","flame" + _loc2_,_loc2_);
      flame._x = this.mContainer._x + Math.random() * 20 - 10;
      flame._y = this.mContainer._y + Math.random() * 20 - 10;
      flame._rotation = Math.random() * 360;
      flame._xscale = flame._yscale = Math.random() * 10 + 10;
      flame.vx = 0;
      flame.vy = 0;
      var _loc3_ = function()
      {
         this.moveFlame(flame);
      };
      flame.onEnterFrame = mx.utils.Delegate.create(this,_loc3_);
   }
   function moveFlame(clip)
   {
      clip.vx += 0.1;
      clip.vy += -0.1;
      clip.vx *= 0.9;
      clip.vy *= 0.9;
      if(this.mWindEnabled)
      {
         clip._x += clip.vx + this.mWind.x * this.SMOKE_WIND_DAMPENING;
         clip._y += clip.vy + this.mWind.y * this.SMOKE_WIND_DAMPENING;
      }
      else
      {
         clip._x += clip.vx;
         clip._y += clip.vy;
      }
      clip._xscale = clip._yscale += 4;
      clip._alpha -= 1.5;
      if(clip._alpha < 0)
      {
         delete clip.onEnterFrame;
         clip.removeMovieClip();
      }
   }
}
