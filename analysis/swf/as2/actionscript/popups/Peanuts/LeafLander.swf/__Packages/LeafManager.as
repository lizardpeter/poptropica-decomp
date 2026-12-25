class LeafManager
{
   var dispatchEvent;
   var mFallTimer;
   var mGroup;
   var mLeafContainer;
   var mLeafLandingTarget;
   var mScope;
   var mTimer;
   var mLeavesFalling = 0;
   var mCurrentMaxFallingLeaves = 1;
   var mInGame = false;
   var mBoost = false;
   var MAX_LANDING_VELOCITY = 1.5;
   var MAX_Y = 475;
   var MIN_FALL_WAIT = 2;
   var MAX_FALL_WAIT = 4;
   var BOOST_RANGE_X = 100;
   var BOOST_RANGE_Y = 300;
   var MAX_FALLING_LEAVES = 2;
   var LEAF_RESTORE_TIME = 5;
   function LeafManager(scope)
   {
      this.mScope = scope;
      this.mLeafContainer = this.mScope.createEmptyMovieClip("leafContainer",this.mScope.getNextHighestDepth());
      this.mLeafContainer.onMouseDown = Delegate.create(this,this.mouseDownEvent);
      this.mLeafContainer.onMouseUp = Delegate.create(this,this.mouseUpEvent);
      this.mGroup = new GroupManager();
      this.mTimer = new FrameTimer();
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      this.gameDone();
      var _loc3_ = this.mGroup.getAllElements();
      var _loc4_;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = _loc3_[_loc2_];
         _loc4_.removeEventListener("LeafSettled",this.leafSettledEvent);
         _loc2_ = _loc2_ + 1;
      }
      this.mGroup.applyToAll("destroy");
      this.mLeafContainer.removeMovieClip();
      this.mGroup.deleteAllElements();
      delete this.mLeafContainer.onMouseDown;
      delete this.mLeafContainer.onMouseUp;
      this.mLeafContainer = null;
   }
   function update(playerX, playerY)
   {
      if(this.mInGame)
      {
         this.updateLeaves(playerX,playerY);
      }
   }
   function updateLeaves(playerX, playerY)
   {
      var _loc2_;
      var _loc3_;
      var _loc13_;
      var _loc10_ = this.mGroup.getTotalGroupElements();
      var _loc6_;
      var _loc7_;
      var _loc5_ = 0;
      var _loc8_ = 0;
      var _loc4_ = 0;
      while(_loc4_ < _loc10_)
      {
         _loc2_ = this.mGroup.getElementByIndex(_loc4_);
         if(!_loc2_.isLocked())
         {
            if(!_loc2_.isFlapping() && !_loc2_.isSettling())
            {
               _loc3_ = _loc2_.getClip();
               if(_loc3_._y > this.MAX_Y)
               {
                  _loc2_.settle();
                  this.dispatchEvent({type:"LeafMissed"});
                  this.mLeavesFalling--;
               }
               _loc6_ = _loc3_._x - playerX;
               _loc7_ = _loc3_._y - playerY;
               if(this.mBoost && Math.abs(_loc6_) <= this.BOOST_RANGE_X && Math.abs(_loc7_) <= this.BOOST_RANGE_Y)
               {
                  _loc5_ = (this.BOOST_RANGE_X - Math.abs(_loc6_)) / this.BOOST_RANGE_X;
                  _loc8_ = (this.BOOST_RANGE_Y - Math.abs(_loc7_)) / this.BOOST_RANGE_Y;
                  if(_loc6_ < 0)
                  {
                     _loc5_ = - _loc5_;
                  }
                  _loc2_.boost(_loc5_ * 0.85,- Math.abs(_loc8_));
               }
               else
               {
                  _loc2_.float();
               }
               if(CollisionDetection.checkForCollision(_loc3_,this.mLeafLandingTarget))
               {
                  _loc2_.settle();
                  this.dispatchEvent({type:"LeafLanded"});
                  this.mLeavesFalling--;
               }
            }
            _loc2_.update();
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function increaseMaxFallingLeaves()
   {
      if(this.mCurrentMaxFallingLeaves < this.MAX_FALLING_LEAVES)
      {
         this.mCurrentMaxFallingLeaves++;
      }
   }
   function clear()
   {
      this.mGroup.applyToAll("destroy");
      this.mLeafContainer.removeMovieClip();
      this.mGroup.deleteAllElements();
      this.mLeafContainer = this.mScope.createEmptyMovieClip("leafContainer",this.mScope.getNextHighestDepth());
      this.mLeafContainer.onMouseDown = Delegate.create(this,this.mouseDownEvent);
      this.mLeafContainer.onMouseUp = Delegate.create(this,this.mouseUpEvent);
   }
   function start()
   {
      this.mInGame = true;
      this.mGroup.applyToAll("flap");
      this.doDelayedFall();
   }
   function add(pos, clip)
   {
      var _loc2_ = new Leaf(this.mLeafContainer,"leaf",pos,clip);
      _loc2_.addEventListener("LeafSettled",this.leafSettledEvent);
      _loc2_.setID(this.mGroup.addElement(_loc2_));
      return _loc2_;
   }
   function setLeafLandingTarget(clip)
   {
      this.mLeafLandingTarget = clip;
   }
   function getClip()
   {
      return this.mLeafContainer;
   }
   function leafSettledEvent(event)
   {
      this.mTimer.setTimer(this.LEAF_RESTORE_TIME,Delegate.create(this,this.restore,event.id));
   }
   function restore(id)
   {
      var _loc2_ = this.mGroup.getElementByID(id);
      _loc2_.restore();
   }
   function doFall()
   {
      if(!this.mInGame)
      {
         return undefined;
      }
      var _loc4_;
      var _loc3_;
      var _loc2_;
      if(this.mLeavesFalling < this.mCurrentMaxFallingLeaves)
      {
         _loc3_ = utils.Utils.getRandomNumber(0,this.mGroup.getTotalGroupElements(),Math.floor);
         _loc2_ = this.mGroup.getElementByIndex(_loc3_);
         if(_loc2_ != undefined && _loc2_ != null)
         {
            if(_loc2_.isFlapping())
            {
               _loc2_.flap(false);
               _loc4_ = _loc2_.getClip();
               _loc4_.swapDepths(this.mLeafContainer.getNextHighestDepth());
               _loc2_.float();
               this.mLeavesFalling++;
            }
         }
         else
         {
            utils.Logger.log("LeafManager :: ERROR - leaf is null : " + _loc2_,utils.Logger.ERROR);
         }
      }
      if(this.mGroup.getTotalGroupElements() > 0)
      {
         this.doDelayedFall();
      }
   }
   function doDelayedFall()
   {
      this.mFallTimer = this.mTimer.setTimer(utils.Utils.getRandomNumber(this.MIN_FALL_WAIT,this.MAX_FALL_WAIT),Delegate.create(this,this.doFall));
   }
   function mouseDownEvent(e)
   {
      if(this.mInGame)
      {
         this.mBoost = true;
         this.dispatchEvent({type:"Blow"});
      }
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function mouseUpEvent(e)
   {
      if(this.mInGame)
      {
         this.mBoost = false;
         this.dispatchEvent({type:"StopBlow"});
      }
   }
   function gameDone()
   {
      this.mCurrentMaxFallingLeaves = 1;
      this.mLeavesFalling = 0;
      this.mInGame = false;
      this.mBoost = false;
      this.mTimer.clearTimer(this.mFallTimer);
   }
}
