class Leaf
{
   var mMaxPeriod = 10;
   var mLocked = false;
   var mPeriod = 0;
   var mFlap = false;
   var mSettle = false;
   static var ROTATE_RATE = 2;
   static var DECCELERATION = 0.99;
   static var ACCELERATION = 1;
   static var SETTLE_DECAY = 0.75;
   static var MAX_VELOCITY = 10;
   static var MIN_VELOCITY = 0.1;
   static var GRAVITY = 0.125;
   static var LEAF_RESET_TIME = 3;
   static var STATE_EMPTY = 0;
   static var STATE_FILLING = 1;
   static var STATE_FULL = 2;
   static var STATE_LOCKED = 3;
   static var STATE_HIDDEN = 4;
   static var STATE_DRAGGING = 5;
   function Leaf(scope, asset, position, clip) /*: 7 6 5 4 3 */
   {
      trace("Leaf :: Creating Leaf : " + arguments);
      this.mScope = scope;
      this.mAsset = asset;
      this.mPosition = position;
      this.mVelocity = new flash.geom.Point(0, 0);
      this.mTargetVelocity = new flash.geom.Point(0, 0);
      mx.events.EventDispatcher.initialize(this);
      caurina.transitions.properties.ColorShortcuts.init();
      if(clip == undefined)
      {
         this.create();
      }
      else
      {
         this.mClip = clip;
         this.mClip.art.gotoAndStop(Math.ceil(Math.random() * this.mClip.art._totalframes));
      }
      this.mTimer = new FrameTimer();
   }
   function destroy()
   {
      delete this.mPosition;
      delete this.mScope;
      caurina.transitions.Tweener.removeTweens(this.mClip);
      this.remove();
   }
   function restore() /*: 5 */
   {
      caurina.transitions.Tweener.addTween(this.mClip.art, {_xscale: 0, _yscale: 0, time: 1.5});
      this.mTimer.setTimer(Leaf.LEAF_RESET_TIME, Delegate.create(this, this.reset));
   }
   function reset() /*: 5 */
   {
      this.restoreClipPosition();
      this.mLocked = false;
      this.mSettle = false;
      this.mFlap = true;
      this.mVelocity = new flash.geom.Point(0, 0);
      this.mTargetVelocity = new flash.geom.Point(0, 0);
      this.mClip.art.gotoAndStop(Math.ceil(Math.random() * this.mClip.art._totalframes));
      caurina.transitions.Tweener.addTween(this.mClip.art, {_xscale: 100, _yscale: 100, time: 1.5});
   }
   function update()
   {
      if(this.mSettle)
      {
         this.float();
      }
      if(this.mFlap)
      {
         if(this.mPeriod == null)
         {
            this.mPeriod = Math.random() * 6;
         }
         else
         {
            if(this.mPeriod < this.mMaxPeriod)
            {
               this.mPeriod += 0.37;
            }
            else
            {
               this.mMaxPeriod = utils.Utils.getRandomNumber(1, 10, Math.floor);
               this.mPeriod = Math.random() * 6;
            }
            this.mClip.art._rotation += Math.sin(this.mPeriod);
         }
      }
      else
      {
         this.mClip._x += this.mVelocity.x;
         this.mClip._y += this.mVelocity.y;
         this.mClip._rotation += this.mVelocity.x;
      }
      if(Math.abs(this.mVelocity.x) > Leaf.MIN_VELOCITY)
      {
         this.mVelocity.x *= Leaf.DECCELERATION;
      }
      if(Math.abs(this.mVelocity.y) > Leaf.MIN_VELOCITY)
      {
         this.mVelocity.y *= Leaf.DECCELERATION;
      }
   }
   function flap(doFlap)
   {
      if(doFlap == undefined)
      {
         doFlap = true;
      }
      this.mFlap = doFlap;
   }
   function isFlapping()
   {
      return this.mFlap;
   }
   function isSettling()
   {
      return this.mSettle;
   }
   function settle()
   {
      this.mSettle = true;
   }
   function boost(x, y) /*: 6 5 4 */
   {
      this.mPeriod = null;
      var _loc3_ = Leaf.ACCELERATION * x;
      var _loc2_ = Leaf.ACCELERATION * y;
      if(Math.abs(this.mVelocity.x + _loc3_) <= Leaf.MAX_VELOCITY)
      {
         this.mVelocity.x += _loc3_;
      }
      if(Math.abs(this.mVelocity.y + _loc2_) <= Leaf.MAX_VELOCITY)
      {
         this.mVelocity.y += _loc2_;
      }
   }
   function float() /*: 4 */
   {
      if(this.mSettle)
      {
         this.mVelocity.x *= Leaf.SETTLE_DECAY;
         this.mVelocity.y *= Leaf.SETTLE_DECAY;
         if(this.mVelocity.x <= Leaf.MIN_VELOCITY && this.mVelocity.y <= Leaf.MIN_VELOCITY)
         {
            this.dispatchEvent({type: "LeafSettled", id: this.mID});
            this.lock();
         }
         return;
      }
      if(this.mVelocity.y > Leaf.MIN_VELOCITY)
      {
         if(this.mPeriod == null)
         {
            this.mPeriod = Math.random() * 6;
         }
         else
         {
            this.mPeriod += 0.05;
            this.mVelocity.x += Math.sin(this.mPeriod) / 25;
         }
      }
      if(Math.abs(this.mVelocity.y) < Leaf.MAX_VELOCITY)
      {
         this.mVelocity.y += Leaf.GRAVITY;
      }
      else
      {
         this.mVelocity.y = Leaf.MAX_VELOCITY;
      }
   }
   function setVelocity(x, y) /*: 4 3 2 */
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
      return new flash.geom.Point(this.mClip._x, this.mClip._y);
   }
   function setPosition(x, y) /*: 4 3 2 */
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
   function getState()
   {
      return this.mState;
   }
   function getVelocity()
   {
      return this.mVelocity;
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
   function display(scope, fit, position) /*: 6 5 0 4 */
   {
      var _loc3_ = this.mScope.getNextHighestDepth();
      var _loc2_ = scope.attachMovie(this.mAsset, this.mAsset + _loc3_, _loc3_);
      if(position)
      {
         _loc2_._x = this.mPosition.x;
         _loc2_._y = this.mPosition.y;
      }
      return _loc2_;
   }
   function create()
   {
      this.mClip = this.display(this.mScope, true, true);
   }
   function rollOverEvent()
   {
      LeafLander.setHand();
   }
   function rollOutEvent()
   {
      LeafLander.setArrow();
   }
   function pressEvent() /*: 3 */
   {
      this.dispatchEvent({type: "LeafPressed"});
   }
   function hide()
   {
      this.mClip._visible = false;
      this.setState(Leaf.STATE_HIDDEN);
   }
   function show()
   {
      this.mClip._visible = true;
      this.setState(Leaf.STATE_EMPTY);
   }
   function remove()
   {
      this.mClip.removeMovieClip();
   }
   function setState(state)
   {
      this.mState = state;
   }
}
