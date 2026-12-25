class Building
{
   var mFlameContainer = null;
   var mDamage = 0;
   var mFireIntensity = 0;
   var mBurning = false;
   var mTotalFlames = 0;
   var MAX_DAMAGE = 100;
   var MAX_FIRE_INTENSITY = 35;
   var FLAME_ASSET = "FireEffect";
   var MAX_FLAMES = 1;
   var DAMAGE_RATE = 5.5;
   var REPAIR_RATE = 5;
   var mDestroyed = false;
   var mBurnCounter = 0;
   var BURN_WAIT = 31;
   var mInitX = 0;
   var mInitY = 0;
   var mSmokeCounter = 0;
   var mDamageBar = null;
   var SMOKE_WAIT = 3;
   var SMOKE_ASSET = "smoke";
   var DAMAGE_BAR_ASSET = "damageBar";
   var mShowDamage = false;
   var DESTROYED_BUILDING_ASSET = "buildingDead";
   function Building(container, clip) /*: 5 4 3 */
   {
      trace("Building :: new building : " + arguments);
      this.mContainer = container;
      this.mClip = clip;
      this.mPyro = new fx.Pyro(this.mContainer);
      mx.events.EventDispatcher.initialize(this);
      caurina.transitions.properties.ColorShortcuts.init();
   }
   function destroy()
   {
   }
   function reset()
   {
      caurina.transitions.Tweener.removeTweens(this.mClip);
      this.mClip._x = this.mInitX;
      this.mClip._y = this.mInitY;
      this.mBurnCounter = 0;
      this.mBurning = false;
      this.mDestroyed = false;
      this.mFireIntensity = 0;
      this.mDamage = 0;
      this.removeFlames();
      caurina.transitions.Tweener.removeTweens(this.mDamageBar);
      caurina.transitions.Tweener.removeTweens(this.mDestroyedBuilding);
      this.mDestroyedBuilding.removeMovieClip();
      this.mDamageBar.removeMovieClip();
      this.mDamageBar = null;
      this.mDestroyedBuilding = null;
   }
   function toString()
   {
      return "Building " + this.mClip;
   }
   function update(cameraOffset)
   {
      if(!this.mDestroyed)
      {
         if(this.mBurning)
         {
            if(this.mSmokeCounter > this.SMOKE_WAIT)
            {
               this.addSmoke();
               this.mSmokeCounter = 0;
            }
            else
            {
               this.mSmokeCounter++;
            }
            if(this.mBurnCounter > this.BURN_WAIT)
            {
               this.mBurnCounter = 0;
               this.takeDamage();
            }
            else
            {
               this.mBurnCounter++;
            }
         }
         else
         {
            this.mClip._alpha = 100;
         }
      }
   }
   function getClip()
   {
      return this.mClip;
   }
   function isBurning()
   {
      return this.mBurning;
   }
   function checkHits(actor)
   {
      if(!this.mDestroyed)
      {
         if(actor.checkBulletHit(this.mClip, true))
         {
            if(actor.toString() == "Player")
            {
               this.repair();
            }
            else if(actor.toString() == "Enemy")
            {
               this.takeDamage(true);
            }
         }
      }
   }
   function setID(id)
   {
      this.mID = id;
   }
   function getID()
   {
      return this.mID;
   }
   function collapse() /*: 6 */
   {
      this.hideDamageBar();
      caurina.transitions.Tweener.addTween(this.mClip, {time: 1, transition: "easeOutSine", _alpha: 0, onComplete: Delegate.create(this, this.collapsed)});
   }
   function get position()
   {
      return new flash.geom.Point(this.mContainer._x + this.mClip._x, this.mContainer._y + this.mClip._y);
   }
   function showDamage(show)
   {
      this.mShowDamage = show;
   }
   function setRepairRate(rate)
   {
      this.REPAIR_RATE = rate;
   }
   function setBurnRate(rate)
   {
      this.DAMAGE_RATE = rate;
   }
   function showDamageBar()
   {
      var _loc4_ = new MovieClipLoader();
      var _loc2_ = new Object();
      var _loc3_ = this.mContainer.getNextHighestDepth();
      _loc4_.addListener(_loc2_);
      _loc2_.onLoadInit = Delegate.create(this, this.setupDamageBar);
      this.mDamageBar.removeMovieClip();
      this.mDamageBar = this.mContainer.createEmptyMovieClip(this.DAMAGE_BAR_ASSET + _loc3_, _loc3_);
      _loc4_.loadClip(Map.EXTERNAL_ASSET_PREFIX + this.DAMAGE_BAR_ASSET + ".swf", this.mDamageBar);
   }
   function setupDamageBar(clip) /*: 4 0 */
   {
      this.mDamageBar._y = this.mClip._y + this.mDamageBar._height * 0.5 - 40;
      this.mDamageBar._x = this.mClip._x - this.mDamageBar._width * 0.5;
      this.mDamageBar.total._xscale = 0;
      this.mDamageBar._alpha = 0;
      if(this.mClip._xscale < 0)
      {
         this.mDamageBar._xscale = -100;
      }
      caurina.transitions.Tweener.addTween(this.mDamageBar, {_alpha: 100, time: 0.5});
   }
   function showDestroyedBuilding()
   {
      var _loc4_ = new MovieClipLoader();
      var _loc2_ = new Object();
      var _loc3_ = this.mContainer.getNextHighestDepth();
      _loc4_.addListener(_loc2_);
      _loc2_.onLoadInit = Delegate.create(this, this.setupDestroyedBuilding);
      this.mDestroyedBuilding = this.mContainer.createEmptyMovieClip(this.DESTROYED_BUILDING_ASSET + _loc3_, _loc3_);
      _loc4_.loadClip(Map.EXTERNAL_ASSET_PREFIX + this.DESTROYED_BUILDING_ASSET + ".swf", this.mDestroyedBuilding);
   }
   function setupDestroyedBuilding(clip) /*: 4 0 */
   {
      this.mDestroyedBuilding._y = this.mClip._y + this.mClip._height * 0.5;
      this.mDestroyedBuilding._x = this.mClip._x;
      this.mDestroyedBuilding._alpha = 0;
      caurina.transitions.Tweener.addTween(this.mDestroyedBuilding, {_alpha: 100, time: 0.5});
   }
   function hideDamageBar() /*: 5 */
   {
      if(!caurina.transitions.Tweener.isTweening(this.mDamageBar))
      {
         caurina.transitions.Tweener.addTween(this.mDamageBar, {_alpha: 0, time: 0.5, onComplete: Delegate.create(this, this.removeClip, this.mDamageBar)});
      }
   }
   function repair() /*: 4 */
   {
      if(!this.mDestroyed && this.mBurning)
      {
         if(this.mDamage > 0)
         {
            this.mDamage -= this.REPAIR_RATE;
         }
         else
         {
            this.hideDamageBar();
            this.removeFlames();
            this.dispatchEvent({type: "Extinguished", id: this.mID});
            this.mBurnCounter = 0;
            this.mBurning = false;
            this.mFireIntensity = 0;
         }
      }
   }
   function takeDamage(fromEnemy) /*: 5 3 */
   {
      if(!this.mDestroyed)
      {
         if(this.mDamageBar == null && this.mShowDamage)
         {
            this.showDamageBar();
         }
         if(!this.mBurning)
         {
            this.dispatchEvent({type: "Burning", id: this.mID});
         }
         this.mBurning = true;
         if(this.mFireIntensity < this.MAX_FIRE_INTENSITY)
         {
            this.mFireIntensity += this.DAMAGE_RATE;
         }
         if(!fromEnemy || !this.mBurning && fromEnemy)
         {
            this.mDamage += this.DAMAGE_RATE;
            if(this.mDamage > this.MAX_DAMAGE)
            {
               this.mDestroyed = true;
               this.showDestroyedBuilding();
               this.dispatchEvent({type: "MaxDamage", id: this.mID});
            }
            this.mDamageBar.total._xscale = this.mDamage / this.MAX_DAMAGE * 100;
         }
      }
   }
   function collapsed() /*: 4 */
   {
      this.dispatchEvent({type: "Collapsed", id: this.mID});
      this.removeFlames();
   }
   function addSmoke() /*: 12 */
   {
      if(this.mFlameContainer == null)
      {
         this.createFireContainer();
      }
      var _loc3_ = this.mFlameContainer.getNextHighestDepth();
      var _loc4_ = utils.Utils.getRandomNumber(20, 60);
      var _loc2_ = this.mFlameContainer.attachMovie(this.SMOKE_ASSET, this.SMOKE_ASSET + _loc3_, _loc3_, {_x: utils.Utils.getRandomNumber(-5, 5), _y: utils.Utils.getRandomNumber(-3, 3), _xscale: _loc4_, _yscale: _loc4_});
      utils.ColorUtils.setClipColor(_loc2_, this.mPyro.COLOR_ORANGE);
      caurina.transitions.Tweener.addTween(_loc2_, {_color: this.mPyro.COLOR_BLACK, time: 0.35, transition: "linear"});
      _loc2_.onEnterFrame = Delegate.create(this, this.updateSmoke, _loc2_);
   }
   function createFireContainer()
   {
      var _loc2_ = this.mContainer.getNextHighestDepth();
      this.mFlameContainer = this.mContainer.createEmptyMovieClip("flameContainer" + _loc2_, _loc2_);
      this.mFlameContainer._x = this.mInitX = this.mClip._x;
      this.mFlameContainer._y = this.mInitY = this.mClip._y;
   }
   function updateSmoke(clip)
   {
      clip._y -= 5;
      clip._alpha -= 3;
      clip._xscale = clip._yscale += 2;
      clip._rotation += 3;
      if(clip._alpha < 0)
      {
         delete clip.onEnterFrame;
         clip.removeMovieClip();
         false;
      }
   }
   function removeFlames()
   {
      this.mFlameContainer.removeMovieClip();
      this.mFlameContainer = null;
      this.mTotalFlames = 0;
   }
   function removeClip(clip)
   {
      delete clip.onEnterFrame;
      clip.removeMovieClip();
      clip = null;
   }
}
