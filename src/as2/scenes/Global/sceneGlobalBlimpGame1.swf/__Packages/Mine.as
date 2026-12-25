class Mine
{
   var mDestroyed = false;
   var mInitX = 0;
   var mInitY = 0;
   var mPeriod = 0;
   var mPoweringUp = false;
   var mSpinVelocity = 0;
   var mInPosition = false;
   var MAX_SPIN_VELOCITY = 20;
   var SPIN_ACCELERATION = 0.4;
   var POWER_UP_DISTANCE = 250;
   var SPIN_DISTANCE = 150;
   var QUICK_SPIN_DISTANCE = 75;
   function Mine(container, clip) /*: 5 4 3 */
   {
      trace("Mine :: new Mine : " + arguments);
      this.mContainer = container;
      this.mClip = clip;
      this.mClip._visible = false;
      this.mClip.light._alpha = 0;
      this.mInitX = this.mClip._x;
      this.mInitY = this.mClip._y;
      mx.events.EventDispatcher.initialize(this);
   }
   function destroy()
   {
      caurina.transitions.Tweener.removeTweens(this.mClip);
      this.mClip._visible = false;
   }
   function deploy(position) /*: 9 3 */
   {
      this.mInPosition = false;
      var _loc2_ = flash.geom.Point.distance(new flash.geom.Point(this.mInitX, this.mInitY), position);
      var _loc4_ = _loc2_ / 200;
      this.mClip._x = position.x;
      this.mClip._y = position.y;
      this.mClip._visible = true;
      caurina.transitions.Tweener.addTween(this.mClip, {_x: this.mInitX, _y: this.mInitY, transition: "easeInOutSine", time: _loc4_, onComplete: Delegate.create(this, this.inPosition, true)});
   }
   function reset()
   {
      caurina.transitions.Tweener.removeTweens(this.mClip);
      this.mClip._x = this.mInitX;
      this.mClip._y = this.mInitY;
      this.mDestroyed = false;
      this.mClip._visible = true;
      this.mClip._rotation = 0;
      this.mClip.light._alpha = 0;
      this.mSpinVelocity = 0;
      this.mPoweringUp = false;
      this.mPeriod = 0;
      this.mClip._visible = false;
      this.mInPosition = false;
   }
   function toString()
   {
      return "mine";
   }
   function update(cameraOffset)
   {
      if(!this.mDestroyed && this.mClip._visible)
      {
         this.mClip._y += Math.sin(this.mPeriod);
         this.mPeriod += 0.1;
      }
   }
   function getClip()
   {
      return this.mClip;
   }
   function checkProximity(clip) /*: 6 3 */
   {
      var _loc2_ = 99999;
      if(!this.mDestroyed && this.mClip._visible)
      {
         _loc2_ = Math.abs(clip._x - this.mClip._x) + Math.abs(clip._y - this.mClip._y);
         if(_loc2_ < this.POWER_UP_DISTANCE)
         {
            if(!this.mPoweringUp)
            {
               this.mPoweringUp = true;
               caurina.transitions.Tweener.removeTweens(this.mClip.light);
               caurina.transitions.Tweener.addTween(this.mClip.light, {_alpha: 100, time: 1});
            }
            if(_loc2_ < this.SPIN_DISTANCE)
            {
               if(this.mSpinVelocity < this.MAX_SPIN_VELOCITY)
               {
                  if(_loc2_ < this.QUICK_SPIN_DISTANCE)
                  {
                     this.mSpinVelocity += this.SPIN_ACCELERATION * 2;
                  }
                  else
                  {
                     this.mSpinVelocity += this.SPIN_ACCELERATION;
                  }
               }
               else
               {
                  this.explode();
               }
            }
            else if(this.mSpinVelocity > 0)
            {
               this.mSpinVelocity -= this.SPIN_ACCELERATION;
            }
         }
         else
         {
            if(this.mPoweringUp)
            {
               this.mPoweringUp = false;
               caurina.transitions.Tweener.removeTweens(this.mClip.light);
               caurina.transitions.Tweener.addTween(this.mClip.light, {_alpha: 0, time: 1});
            }
            if(this.mSpinVelocity > 0)
            {
               this.mSpinVelocity -= this.SPIN_ACCELERATION;
            }
         }
         this.mClip.body._rotation += this.mSpinVelocity;
      }
      return _loc2_;
   }
   function setID(id)
   {
      this.mID = id;
   }
   function getID()
   {
      return this.mID;
   }
   function get position()
   {
      return new flash.geom.Point(this.mContainer._x + this.mClip._x, this.mContainer._y + this.mClip._y);
   }
   function inPosition(state)
   {
      this.mInPosition = state;
   }
   function explode() /*: 4 */
   {
      this.mDestroyed = true;
      this.dispatchEvent({type: "Exploded", id: this.mID});
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
      clip = null;
   }
}
