class helicopter.mapElement.Yeti extends shared.mapElement.MapElement
{
   var dispatchEvent;
   var getPosition;
   var mCollisionPoints;
   var mContainer;
   var mEffectsClip;
   var mMapContainer;
   var mMouseRotate;
   var mScope;
   var mTarget;
   var mTargetVelocity;
   var mVelocity;
   var mTotalVelocity = 0;
   var mAutoPilot = false;
   var mFootprintCounter = 0;
   var mRightFootPrint = true;
   static var LEFT = 0;
   static var RIGHT = 1;
   var MAX_VELOCITY = 5;
   var MIN_VELOCITY = 0.2;
   var ROTATE_RATE = 4;
   var FRICTION = 0.95;
   var ACCELERATION = 0.1;
   function Yeti(scope, position)
   {
      super(scope,position,"yeti");
      mx.events.EventDispatcher.initialize(this);
      this.mVelocity = new flash.geom.Point(0,0);
      this.mTargetVelocity = new flash.geom.Point(0,0);
      this.mEffectsClip = this.mScope.createEmptyMovieClip("fx",this.mScope.getNextHighestDepth());
      this.display();
   }
   function display()
   {
      super.display();
      this.mContainer._xscale = this.mContainer._yscale = 50;
      this.mMouseRotate = new shared.MouseRotate(this.mScope,this.mContainer,this.ROTATE_RATE);
   }
   function moveToTarget(target)
   {
      trace("move to target : " + target);
      if(this.mAutoPilot)
      {
         this.endAutoPilot();
      }
      this.mAutoPilot = true;
      this.mTarget = target;
      this.mMouseRotate.setRotationTargetPosition(target);
   }
   function reset(position)
   {
      this.mAutoPilot = false;
      this.mTarget = null;
      this.mTotalVelocity = 0;
      this.mVelocity = new flash.geom.Point(0,0);
      this.mTargetVelocity = new flash.geom.Point(0,0);
      if(position)
      {
         this.mContainer._x = position.x;
         this.mContainer._y = position.y;
         this.mContainer._rotation = 0;
      }
   }
   function update()
   {
      var _loc7_ = Math.abs(this.mTotalVelocity);
      var _loc3_ = this.getVelocityFactor();
      var _loc6_ = _loc3_;
      if(_loc3_ < 0.75)
      {
         _loc3_ = 0.75;
      }
      this.mTargetVelocity.x = Math.sin(this.mContainer._rotation * 0.017453292519943295) * this.mTotalVelocity;
      this.mTargetVelocity.y = Math.cos(this.mContainer._rotation * 0.017453292519943295) * this.mTotalVelocity * -1;
      var _loc4_ = Math.abs(this.mVelocity.x - this.mTargetVelocity.x);
      var _loc5_ = Math.abs(this.mVelocity.y - this.mTargetVelocity.y);
      var _loc2_ = this.ACCELERATION;
      if(_loc4_ > this.MIN_VELOCITY)
      {
         if(this.mVelocity.x > this.mTargetVelocity.x)
         {
            this.mVelocity.x -= _loc2_;
         }
         else if(this.mVelocity.x < this.mTargetVelocity.x)
         {
            this.mVelocity.x += _loc2_;
         }
      }
      if(_loc5_ > this.MIN_VELOCITY)
      {
         if(this.mVelocity.y > this.mTargetVelocity.y)
         {
            this.mVelocity.y -= _loc2_;
         }
         else if(this.mVelocity.y < this.mTargetVelocity.y)
         {
            this.mVelocity.y += _loc2_;
         }
      }
      if(Math.abs(this.mVelocity.x) > this.MIN_VELOCITY)
      {
         this.mContainer._x += this.mVelocity.x;
      }
      if(Math.abs(this.mVelocity.y) > this.MIN_VELOCITY)
      {
         this.mContainer._y += this.mVelocity.y;
      }
      if(this.mTotalVelocity > 1)
      {
         this.mContainer.gotoAndStop("run");
      }
      else
      {
         this.mContainer.gotoAndStop("stand");
      }
      if(this.mAutoPilot)
      {
         this.mMouseRotate.update();
         this.accelerate();
         if(flash.geom.Point.distance(this.mTarget,this.getPosition()) < 25)
         {
            this.reachedTarget();
         }
      }
   }
   function doFootPrint()
   {
      var _loc3_ = this.mEffectsClip.getNextHighestDepth();
      var _loc2_ = this.mEffectsClip.attachMovie("footPrint","footPrint" + _loc3_,_loc3_);
      _loc2_._xscale = _loc2_._yscale = 50;
      _loc2_._rotation = this.mContainer._rotation;
      if(this.mRightFootPrint)
      {
         _loc2_._xscale = -50;
         _loc2_._x = this.mCollisionPoints[RIGHT].x;
         _loc2_._y = this.mCollisionPoints[RIGHT].y;
      }
      else
      {
         _loc2_._x = this.mCollisionPoints[LEFT].x;
         _loc2_._y = this.mCollisionPoints[LEFT].y;
      }
      this.mRightFootPrint = !this.mRightFootPrint;
      _loc2_.time = 0;
      _loc2_.onEnterFrame = Delegate.create(this,this.fadeFootPrint,_loc2_);
   }
   function fadeFootPrint(clip)
   {
      if(clip.time > 62)
      {
         clip._alpha -= 5;
         if(clip.time > 100)
         {
            delete clip.onEnterFrame;
            clip.removeMovieClip();
         }
      }
      clip.time++;
   }
   function checkWaterHits(terrain)
   {
      if(this.mTotalVelocity > 1)
      {
         this.localizeCollisionPoints();
         if(CollisionDetection.checkForCollision(this.mContainer,terrain))
         {
            this.createSplash(this.mContainer._x,this.mContainer._y);
         }
         else if(this.mFootprintCounter > 5)
         {
            this.mFootprintCounter = 0;
            this.doFootPrint();
         }
         else
         {
            this.mFootprintCounter++;
         }
      }
   }
   function accelerate()
   {
      if(this.mTotalVelocity < this.MAX_VELOCITY)
      {
         this.mTotalVelocity += this.ACCELERATION;
      }
   }
   function getVelocityFactor()
   {
      var _loc2_ = Math.abs(this.mTotalVelocity);
      return _loc2_ / this.MAX_VELOCITY;
   }
   function endAutoPilot()
   {
      this.mAutoPilot = false;
      this.mTarget = null;
      this.mTotalVelocity = 0;
      this.mVelocity = new flash.geom.Point(0,0);
      this.mTargetVelocity = new flash.geom.Point(0,0);
      this.mMouseRotate.setRotationTargetPosition(null);
   }
   function setMapContainer(container)
   {
      this.mMapContainer = container;
   }
   function reachedTarget()
   {
      this.endAutoPilot();
      this.dispatchEvent({type:"ReachedTarget",position:this.mTarget});
   }
   function createSplash(x, y, minScale, maxScale, splashSpeed)
   {
      var _loc5_;
      var _loc2_;
      var _loc8_ = 3;
      if(minScale == undefined)
      {
         minScale = 50 * this.getVelocityFactor();
      }
      if(maxScale == undefined)
      {
         maxScale = 120 * this.getVelocityFactor();
      }
      if(splashSpeed == undefined)
      {
         splashSpeed = 5.5 * this.getVelocityFactor();
      }
      var _loc4_ = 0;
      while(_loc4_ <= _loc8_)
      {
         _loc5_ = this.mEffectsClip.getNextHighestDepth();
         _loc2_ = this.mEffectsClip.attachMovie("splashDrop","drop" + _loc5_,_loc5_);
         _loc2_._x = x + Math.random() * 20 - 10;
         _loc2_._y = y + Math.random() * 20 - 10;
         _loc2_.vx = Math.random() * splashSpeed - splashSpeed * 0.5;
         _loc2_.vy = Math.random() * splashSpeed - splashSpeed * 0.5;
         _loc2_._xscale = _loc2_._yscale = utils.Utils.getRandomNumber(minScale,maxScale);
         _loc2_._rotation = Math.random() * 360;
         _loc2_.onEnterFrame = Delegate.create(this,this.moveDrop,_loc2_);
         _loc4_ = _loc4_ + 1;
      }
   }
   function moveDrop(clip)
   {
      clip._x += clip.vx;
      clip._y += clip.vy;
      clip.vx *= 0.9;
      clip.vy *= 0.9;
      clip._alpha -= 5;
      clip._xscale -= 5;
      clip._yscale -= 5;
      if(clip._alpha < 0)
      {
         delete clip.onEnterFrame;
         clip.removeMovieClip();
      }
   }
   function localizeCollisionPoints()
   {
      this.mCollisionPoints = new Array();
      this.mCollisionPoints[LEFT] = new flash.geom.Point(-15,0);
      this.mCollisionPoints[RIGHT] = new flash.geom.Point(15,0);
      var _loc2_ = 0;
      while(_loc2_ < this.mCollisionPoints.length)
      {
         this.mContainer.localToGlobal(this.mCollisionPoints[_loc2_]);
         this.mCollisionPoints[_loc2_].x -= this.mMapContainer._x + com.poptropica.models.PopModelConst.gameplayX;
         this.mCollisionPoints[_loc2_].y -= this.mMapContainer._y + com.poptropica.models.PopModelConst.gameplayY;
         _loc2_ = _loc2_ + 1;
      }
   }
}
