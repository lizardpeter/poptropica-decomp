class VelocityModifier
{
   var mPower = 0;
   var mPoints = 0;
   var BASE_POWER = 10;
   var mMultiply = false;
   var mFireCooldown = 0;
   var COOLDOWN_TIME = 15;
   var mActive = false;
   var BASE_POINTS = 1000;
   var mLock = false;
   var POINTS_ASSET = "gotPoints";
   var mUseCount = 0;
   var MAX_USES = 3;
   var mPreciseHitDetection = false;
   var mMinItemVelocity = 0;
   var mPointMultiplier = 1;
   function VelocityModifier(asset, power, effect)
   {
      this.mAsset = asset;
      if(this.mAsset.art._totalframes > 1)
      {
         this.mAsset.art.gotoAndStop(utils.Utils.getRandomNumber(1, this.mAsset.art._totalframes + 1, Math.floor));
      }
      this.mPosition = new flash.geom.Point(this.mAsset._x, this.mAsset._y);
      this.mPoints = this.BASE_POINTS;
      if(power != undefined)
      {
         this.mPower = this.BASE_POWER = power;
      }
      if(effect != undefined)
      {
         this.mEffect = effect;
      }
      else
      {
         this.syncWithAsset();
      }
      this.mInitRotation = this.mAsset._rotation;
      this.mInitScale = this.mAsset._xscale;
      mx.events.EventDispatcher.initialize(this);
      trace("VelocityModifier :: new " + arguments);
   }
   function checkPlayerHit()
   {
      if(this.mPreciseHitDetection)
      {
         return Boolean(CollisionDetection.checkForCollision(this.mPlayer.__get__hit(), this.__get__hit(), 255));
      }
      else
      {
         return <MovieClip>(this.mPlayer.__get__hit().hit).hitTest(this.__get__hit());
      }
   }
   function set multiply(doMultiply)
   {
      this.mMultiply = doMultiply;
   }
   function syncWithAsset()
   {
      var _loc2_ = this.mAsset._xscale / 100;
      this.mPower = Math.round(this.BASE_POWER * _loc2_);
      this.mPoints = Math.round(this.BASE_POINTS * _loc2_);
      this.mEffect = new flash.geom.Point();
      this.mEffect.x = Math.sin(this.mAsset._rotation * 3.141592653589793 / 180) * this.mPower;
      this.mEffect.y = Math.cos(this.mAsset._rotation * 3.141592653589793 / 180) * this.mPower * -1;
   }
   function update()
   {
      var _loc2_ = this.mPlayer.__get__position();
      var _loc4_ = Math.abs(_loc2_.x - this.mAsset._x);
      var _loc3_ = Math.abs(_loc2_.y - this.mAsset._y);
      if(!this.mAsset)
      {
         _loc4_ = 0;
         _loc3_ = 0;
      }
      if(_loc4_ < 1000 && _loc3_ < 1000)
      {
         if(this.mFireCooldown > 0)
         {
            this.mFireCooldown--;
         }
         this.checkPlayerHit();
         return true;
      }
      else
      {
         this.mFireCooldown = 0;
         return false;
      }
   }
   function get position()
   {
      return new flash.geom.Point(this.mAsset._x, this.mAsset._y);
   }
   function fire() /*: 4 */
   {
      if(this.mActive && this.mFireCooldown <= 0)
      {
         this.mFireCooldown = this.COOLDOWN_TIME;
         this.mUseCount++;
         if(this.mUseCount == 1)
         {
            if(this.mAsset.item && Math.abs(this.mPlayer.__get__velocity().x) + Math.abs(this.mPlayer.__get__velocity().y) > this.mMinItemVelocity)
            {
               this.dispatchEvent({type: "CheckItem", item: this.mAsset.item});
            }
         }
         if(this.mMultiply)
         {
            this.mPlayer.__get__velocity().x *= this.mEffect.x;
            this.mPlayer.__get__velocity().y *= this.mEffect.y;
         }
         else
         {
            this.mPlayer.__set__velocity(this.mEffect);
         }
      }
   }
   function get hit()
   {
      return this.mAsset;
   }
   function set active(isActive)
   {
      this.mActive = isActive;
   }
   function get active()
   {
      return this.mActive;
   }
   function get player()
   {
      return this.mPlayer;
   }
   function set player(player)
   {
      this.mPlayer = player;
   }
   function addPoints(noEffect, points) /*: 13 12 8 */
   {
      if(points == undefined)
      {
         points = this.mPoints;
         this.updatePoints();
      }
      points *= this.mPointMultiplier;
      if(points > 0)
      {
         if(!noEffect)
         {
            _loc3_ = this.mAsset._parent.getNextHighestDepth();
            _loc2_ = this.mAsset._parent.attachMovie(this.POINTS_ASSET, this.POINTS_ASSET + _loc3_, _loc3_, {_x: this.mAsset._x, _y: this.mAsset._y});
            _loc2_.label.text = points;
            caurina.transitions.Tweener.addTween(_loc2_, {transition: "linear", time: 1, _y: _loc2_._y - 100, _alpha: 0, onComplete: Delegate.create(this, this.removeClip, _loc2_)});
            utils.ImageUtils.customBounceTransition(this.mAsset, this.mInitScale + 15, undefined, this.mInitScale);
         }
         this.dispatchEvent({type: "AddPoints", points: points});
      }
   }
   function exit() /*: 3 */
   {
      this.dispatchEvent({type: "Exit"});
   }
   function set lock(doLock)
   {
      this.mLock = doLock;
   }
   function get lock()
   {
      return this.mLock;
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function set id(id)
   {
      this.mID = id;
   }
   function get id()
   {
      return this.mID;
   }
   function set count(count)
   {
      this.mUseCount = count;
   }
   function get count()
   {
      return this.mUseCount;
   }
   function updatePoints()
   {
      if(this.mUseCount > -1 && this.mPoints > 0)
      {
         this.mPoints = Math.floor(this.mPoints / (this.mUseCount + 1));
      }
      if(this.mPoints < 1)
      {
         this.mPoints = 0;
      }
      if(this.MAX_USES > 0)
      {
         if(this.mUseCount == this.MAX_USES)
         {
            this.hitMaxUses();
         }
      }
   }
   function hitMaxUses() /*: 4 */
   {
      this.dispatchEvent({type: "MaxUses", id: this.mID});
      this.hideTransition();
   }
   function hideTransition() /*: 6 */
   {
      caurina.transitions.Tweener.addTween(this.mAsset.art, {transition: "linear", time: 0.35, _alpha: 0, onComplete: Delegate.create(this, this.removeEvent)});
   }
   function removeEvent()
   {
      this.mAsset._visible = false;
      this.mAsset.removeMovieClip();
   }
   function set pointMultiplier(multiplier)
   {
      this.mPointMultiplier = multiplier;
   }
   function get pointMultiplier()
   {
      return this.mPointMultiplier;
   }
}
