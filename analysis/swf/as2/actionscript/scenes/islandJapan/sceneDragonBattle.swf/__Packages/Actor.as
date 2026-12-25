class Actor
{
   var CRASH_TARGET_Y;
   var SEGMENT_DATA;
   var dispatchEvent;
   var mAimTarget;
   var mBuildingManager;
   var mClip;
   var mContainer;
   var mFireContainer;
   var mFrontLeg;
   var mHitClip;
   var mID;
   var mMapElement;
   var mMouseRotate;
   var mPosition;
   var mRearLeg;
   var mSegmentContainer;
   var mSegments;
   var mTargetVelocity;
   var mVelocity;
   var mNearDeath = false;
   var mLocked = false;
   var mPeriod = 0;
   var mMaxPeriod = 10;
   var mAcceleration = 0;
   var mCrashing = false;
   var mTotalVelocity = 0;
   var mMaxVelocity = 0;
   var mSettle = false;
   var mTotalDamage = 0;
   var mAfterburnerActive = false;
   var mFiring = false;
   var mFlying = true;
   var TOTAL_SEGMENTS = 10;
   var FIRE_ASSET = "fire";
   var SMOKE_TRAIL_INIT_ALPHA = 100;
   var SMOKE_TRAIL_SIZE = 175;
   var ROTATE_RATE = 4;
   var DECCELERATION = 0.99;
   var ACCELERATION = 0.5;
   var SETTLE_DECAY = 0.75;
   var MAX_VELOCITY = 15;
   var MIN_VELOCITY = 0.1;
   var GRAVITY = 0.2;
   var MAX_DAMAGE = 100;
   var BULLET_DAMAGE = 1;
   var SMALL_EXPLOSION_WAIT = 10;
   var mScale = 25;
   var BASE_SCALE = 30;
   var BASE_MAX_VELOCITY = Actor.prototype.MAX_VELOCITY;
   var BASE_ACCELERATION = Actor.prototype.ACCELERATION;
   function Actor(container, position, asset)
   {
      this.mContainer = container;
      this.mMapElement = new MapElement(container,position,asset);
      trace("Actor :: new Actor :: " + arguments);
      this.mVelocity = new flash.geom.Point(0,0);
      this.mTargetVelocity = new flash.geom.Point(0,0);
      mx.events.EventDispatcher.initialize(this);
      caurina.transitions.properties.ColorShortcuts.init();
      this.CRASH_TARGET_Y = DragonBattle.GAME_AREA_HEIGHT + 750;
      this.SEGMENT_DATA = new Array({asset:"segment_neck",size:18,intersection:true},{asset:"segment1",size:28,intersection:false},{asset:"segment2",size:28,intersection:true},{asset:"segment_frontleg",size:28,intersection:false},{asset:"segment2",size:28,intersection:true},{asset:"segment1",size:28,intersection:false},{asset:"segment2",size:28,intersection:true},{asset:"segment1",size:28,intersection:false},{asset:"segment3",size:28,intersection:true},{asset:"segment_rearleg",size:28,intersection:false},{asset:"segment4",size:18,intersection:true},{asset:"segment5",size:18,intersection:false},{asset:"segment6",size:18,intersection:true},{asset:"tail",size:14,intersection:false});
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      delete this.mPosition;
      delete this.mContainer;
      this.mSegmentContainer.removeMovieClip();
      this.mFireContainer.removeMovieClip();
      caurina.transitions.Tweener.removeTweens(this.mClip);
      this.remove();
      this.mMapElement.destroy();
   }
   function create()
   {
      this.display(this.mContainer);
      this.mMouseRotate = new MouseRotate(this.mContainer,this.mClip,this.ROTATE_RATE);
      this.mMaxVelocity = this.MAX_VELOCITY;
      this.mAcceleration = this.ACCELERATION;
      this.mHitClip = this.mClip.art;
   }
   function toString()
   {
      return "Actor : " + this.mClip;
   }
   function setBuildingManager(manager)
   {
      this.mBuildingManager = manager;
   }
   function update(cameraOffset)
   {
      if(this.mFlying)
      {
         this.fly();
         this.mClip._x += this.mVelocity.x;
         this.mClip._y += this.mVelocity.y;
      }
      this.mSegments.applyToAll("update");
      this.updateFire();
      if(this.mCrashing)
      {
         if(this.mClip._y > this.CRASH_TARGET_Y)
         {
            this.crashed();
         }
      }
      else if(this.mFiring)
      {
         this.createFire(cameraOffset);
         this.mBuildingManager.checkHits(this);
      }
   }
   function doFly(fly)
   {
      this.mFlying = fly;
   }
   function fire()
   {
      if(!this.mCrashing)
      {
         this.mFiring = true;
         this.mClip.gotoAndStop("fire");
         return true;
      }
      return false;
   }
   function ceaseFire()
   {
      this.mClip.gotoAndStop("ready");
      this.mFiring = false;
   }
   function boost()
   {
      if(this.mTotalVelocity < this.mMaxVelocity)
      {
         this.mTotalVelocity += this.mAcceleration;
      }
      else if(this.mTotalVelocity > this.mMaxVelocity)
      {
         this.mTotalVelocity -= this.mAcceleration;
      }
   }
   function fly()
   {
      this.mMouseRotate.update();
      if(!caurina.transitions.Tweener.isTweening(this.mClip))
      {
         if(this.mClip._rotation < 0 && this.mClip._xscale < 0)
         {
            caurina.transitions.Tweener.addTween(this.mClip,{time:0.25,transition:"easeInSine",_xscale:(- this.mScale) * 0.7});
            caurina.transitions.Tweener.addTween(this.mClip,{delay:0.25,time:0,transition:"linear",_xscale:this.mScale * 0.7});
            caurina.transitions.Tweener.addTween(this.mClip,{delay:0.25,time:0.25,transition:"easeOutSine",_xscale:this.mScale});
         }
         else if(this.mClip._rotation > 0 && this.mClip._xscale > 0)
         {
            caurina.transitions.Tweener.addTween(this.mClip,{time:0.25,transition:"easeInSine",_xscale:this.mScale * 0.7});
            caurina.transitions.Tweener.addTween(this.mClip,{delay:0.25,time:0,transition:"linear",_xscale:(- this.mScale) * 0.7});
            caurina.transitions.Tweener.addTween(this.mClip,{delay:0.25,time:0.25,transition:"easeOutSine",_xscale:- this.mScale});
         }
      }
      this.boost();
      this.mTargetVelocity.x = Math.sin(this.mClip._rotation * 0.017453292519943295) * this.mTotalVelocity;
      this.mTargetVelocity.y = Math.cos(this.mClip._rotation * 0.017453292519943295) * this.mTotalVelocity * -1;
      if(Math.abs(this.mVelocity.x - this.mTargetVelocity.x) > this.MIN_VELOCITY)
      {
         if(this.mVelocity.x > this.mTargetVelocity.x)
         {
            this.mVelocity.x -= this.mAcceleration;
         }
         else if(this.mVelocity.x < this.mTargetVelocity.x)
         {
            this.mVelocity.x += this.mAcceleration;
         }
      }
      if(Math.abs(this.mVelocity.y - this.mTargetVelocity.y) > this.MIN_VELOCITY)
      {
         if(this.mVelocity.y > this.mTargetVelocity.y)
         {
            this.mVelocity.y -= this.mAcceleration;
         }
         else if(this.mVelocity.y < this.mTargetVelocity.y)
         {
            this.mVelocity.y += this.mAcceleration;
         }
      }
   }
   function setVelocity(x, y)
   {
      this.mVelocity.x = x;
      this.mVelocity.y = y;
   }
   function setRotation(rotation)
   {
      this.mClip._rotation = rotation;
   }
   function getPosition()
   {
      return new flash.geom.Point(this.mClip._x,this.mClip._y);
   }
   function setPosition(x, y)
   {
      this.mClip._x = x;
      this.mClip._y = y;
   }
   function restoreClipPosition()
   {
      this.mClip._x = this.mPosition.x;
      this.mClip._y = this.mPosition.y;
   }
   function setID(id)
   {
      this.mID = id;
   }
   function getID()
   {
      return this.mID;
   }
   function isCrashing()
   {
      return this.mCrashing;
   }
   function getVelocity()
   {
      return this.mVelocity;
   }
   function getTotalVelocity()
   {
      return this.mTotalVelocity;
   }
   function getBulletDamage()
   {
      return this.BULLET_DAMAGE;
   }
   function getLegClip(rear)
   {
      if(rear)
      {
         return this.mRearLeg;
      }
      return this.mFrontLeg;
   }
   function getClip()
   {
      return this.mClip;
   }
   function lock()
   {
      this.mLocked = true;
   }
   function unlock()
   {
      this.mLocked = false;
   }
   function isLocked()
   {
      return this.mLocked;
   }
   function setScale(scale)
   {
      this.mScale = scale;
   }
   function display(scope)
   {
      this.mClip = this.mMapElement.display(scope);
      this.mClip._xscale = this.mClip._yscale = this.mScale;
      this.addSegments();
      this.mClip.swapDepths(this.mContainer.getNextHighestDepth());
      var _loc2_ = this.mContainer.getNextHighestDepth();
      this.mAimTarget = this.mClip;
      this.mFireContainer = this.mContainer.createEmptyMovieClip("fireContainer" + _loc2_,_loc2_);
   }
   function crash()
   {
      if(!this.mCrashing)
      {
         this.mCrashing = true;
         this.ceaseFire();
         this.dive();
      }
   }
   function dive()
   {
      this.setTargetPosition(new flash.geom.Point(this.mClip._x,this.CRASH_TARGET_Y));
   }
   function explode()
   {
      this.crashed();
   }
   function checkAimTarget(target, basic)
   {
      if(basic)
      {
         return this.mAimTarget.hitTest(target);
      }
      return CollisionDetection.checkForCollision(this.mAimTarget,target);
   }
   function checkBulletHit(target, basic)
   {
      if(basic)
      {
         return this.mFireContainer.hitTest(target);
      }
      return CollisionDetection.checkForCollision(this.mFireContainer,target);
   }
   function checkHit(bullet)
   {
      return CollisionDetection.checkForCollision(bullet,this.mHitClip);
   }
   function takeDamage(damage)
   {
      this.mTotalDamage += damage;
      if(!this.mCrashing)
      {
         if(this.mTotalDamage >= this.MAX_DAMAGE)
         {
            this.dispatchEvent({type:"MaxDamage",id:this.mID});
         }
      }
      if(!this.mNearDeath)
      {
         if(this.mTotalDamage > this.MAX_DAMAGE * 0.7)
         {
            this.mNearDeath = true;
            caurina.transitions.Tweener.addTween(this.mClip,{time:0.1,_color_redOffset:200});
            caurina.transitions.Tweener.addTween(this.mSegmentContainer,{time:0.1,_color_redOffset:200});
         }
         else if(!caurina.transitions.Tweener.isTweening(this.mClip) && !caurina.transitions.Tweener.isTweening(this.mSegmentContainer))
         {
            caurina.transitions.Tweener.addTween(this.mClip,{time:0.1,_color_redOffset:200});
            caurina.transitions.Tweener.addTween(this.mSegmentContainer,{time:0.1,_color_redOffset:200});
            caurina.transitions.Tweener.addTween(this.mClip,{delay:0.1,time:0.25,_color_redOffset:0});
            caurina.transitions.Tweener.addTween(this.mSegmentContainer,{delay:0.1,time:0.25,_color_redOffset:0});
         }
      }
   }
   function getHitClip()
   {
      return this.mClip;
   }
   function remove()
   {
      this.mClip.removeMovieClip();
   }
   function setMaxVelocity(velocity)
   {
      this.BASE_MAX_VELOCITY = this.MAX_VELOCITY = velocity;
   }
   function setAcceleration(acc)
   {
      this.BASE_ACCELERATION = this.ACCELERATION = acc;
   }
   function setRotationRate(rate)
   {
      this.ROTATE_RATE = rate;
      this.mMouseRotate.setRotationRate(this.ROTATE_RATE);
   }
   function setMaxDamage(value)
   {
      this.MAX_DAMAGE = value;
   }
   function setBulletDamage(value)
   {
      this.BULLET_DAMAGE = value;
   }
   function setTargetPosition(position)
   {
      this.mMouseRotate.setRotationTargetPosition(position);
   }
   function setTarget(target)
   {
      this.mMouseRotate.setRotationTarget(target);
   }
   function updateFire()
   {
      for(var _loc2_ in this.mFireContainer)
      {
         this.updateFireClip(this.mFireContainer[_loc2_]);
      }
   }
   function createFire(cameraOffset)
   {
      var _loc3_ = 5;
      var _loc2_ = new flash.geom.Point(this.mClip.fireTarget._x,this.mClip.fireTarget._y);
      this.mClip.localToGlobal(_loc2_);
      _loc2_.x += cameraOffset.x - com.poptropica.models.PopModelConst.gameplayX;
      _loc2_.y += cameraOffset.y - com.poptropica.models.PopModelConst.gameplayY;
      var _loc11_ = _loc2_.x + utils.Utils.getRandomNumber(- _loc3_,_loc3_);
      var _loc10_ = _loc2_.y + utils.Utils.getRandomNumber(- _loc3_,_loc3_);
      var _loc5_ = utils.Utils.getRandomNumber(100,220);
      var _loc6_ = this.mFireContainer.getNextHighestDepth();
      var _loc4_ = this.mFireContainer.attachMovie(this.FIRE_ASSET,this.FIRE_ASSET + _loc6_,_loc6_,{_x:_loc11_,_y:_loc10_,_xscale:_loc5_,_yscale:_loc5_});
      var _loc7_ = utils.Utils.getRandomNumber(20,35);
      var _loc9_ = Math.sin(this.mClip._rotation * 3.141592653589793 / 180) * _loc7_;
      var _loc8_ = Math.cos(this.mClip._rotation * 3.141592653589793 / 180) * _loc7_ * -1;
      _loc4_.velX = _loc9_ + utils.Utils.getRandomNumber(-3,3);
      _loc4_.velY = _loc8_ + utils.Utils.getRandomNumber(-3,3);
   }
   function updateFireClip(clip)
   {
      clip._x += clip.velX;
      clip._y += clip.velY;
      clip.velY += this.GRAVITY;
      clip._alpha -= 3;
      clip._xscale -= 1;
      clip._yscale -= 1;
      if(clip._alpha < 0)
      {
         clip.removeMovieClip();
      }
   }
   function addSegments()
   {
      this.mSegments = new GroupManager();
      var _loc5_ = this.mClip;
      var _loc3_;
      this.mSegmentContainer = this.mContainer.createEmptyMovieClip("segmentContainer",this.mContainer.getNextHighestDepth());
      var _loc2_ = 0;
      while(_loc2_ < this.SEGMENT_DATA.length)
      {
         _loc3_ = new Segment(this.mSegmentContainer,_loc5_,this.SEGMENT_DATA[_loc2_].asset,this.SEGMENT_DATA[_loc2_].size * this.mScale / this.BASE_SCALE,this.SEGMENT_DATA[_loc2_].intersection,this.mScale);
         _loc5_ = _loc3_.getClip();
         if(String(this.SEGMENT_DATA[_loc2_].asset).indexOf("frontleg") > -1)
         {
            this.mFrontLeg = _loc5_.leg;
         }
         else if(String(this.SEGMENT_DATA[_loc2_].asset).indexOf("rearleg") > -1)
         {
            this.mRearLeg = _loc5_.leg;
         }
         this.mSegments.addElement(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      var _loc4_ = 0;
      while(_loc4_ < this.mSegments.getTotalGroupElements())
      {
         _loc3_ = this.mSegments.getElementByIndex(_loc4_);
         if(_loc3_.isIntersection())
         {
            MovieClip(_loc3_.getClip()).swapDepths(this.mContainer.getNextHighestDepth());
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function crashed()
   {
      this.dispatchEvent({type:"Crash",id:this.mID});
   }
   function updateMaxVelocity(rotation)
   {
      if(rotation > 180)
      {
         rotation -= 360;
      }
      else if(rotation < -180)
      {
         rotation += 360;
      }
      var _loc2_ = (180 - (180 - Math.abs(rotation))) / 180;
      if(_loc2_ < 0.6)
      {
         _loc2_ = 0.6;
      }
      this.mMaxVelocity = this.MAX_VELOCITY * _loc2_;
      this.mAcceleration = this.ACCELERATION * _loc2_;
   }
}
