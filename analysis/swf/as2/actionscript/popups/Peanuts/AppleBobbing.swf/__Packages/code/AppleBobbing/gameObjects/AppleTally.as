class code.AppleBobbing.gameObjects.AppleTally
{
   var _appleParticles;
   var _container;
   var _currentTally;
   var _hitSignMovieClip;
   var _size;
   var _tallyAppleMovieClips;
   var _tallyAppleShadowMovieClips;
   var _tallyAppleSuccessMovieClips;
   var _tallyAppleSuccessShakeCounters;
   var _tweenManager;
   static var _LIBRARY_ID_TALLY_APPLE_FULL = "TallyAppleFull";
   static var _LIBRARY_ID_TALLY_APPLE_SHADOW = "TallyAppleShadow";
   static var _LIBRARY_ID_TALLY_APPLE = "TallyApple";
   static var _TALLY_VERTICAL_SPACING = 17.1;
   static var _TALLY_OFFSET_HORIZONTAL = 23.1;
   static var _TALLY_OFFSET_VERTICAL = 23.65;
   static var _SHAKE_TIME = 30;
   var _APPLE_PARTICLE_SPEED = 5;
   var _APPLE_PARTICLE_HEIGHT = 26.6;
   function AppleTally(parentContainer, id, size, location)
   {
      this._size = size;
      if(this._size < 1)
      {
         this._size = 1;
      }
      else
      {
         this._size = Math.floor(this._size);
      }
      this._currentTally = 0;
      this._container = parentContainer.createEmptyMovieClip("tallyContainerMC_" + id,parentContainer.getNextHighestDepth());
      this._container._x = location.x + _TALLY_OFFSET_HORIZONTAL;
      this._container._y = location.y + _TALLY_OFFSET_VERTICAL;
      this._hitSignMovieClip = this._container.createEmptyMovieClip("hitSignHolderMC_" + id,this._container.getNextHighestDepth());
      this._hitSignMovieClip.attachMovie("HitSign","hitSignMC_" + id,this._hitSignMovieClip.getNextHighestDepth());
      this._hitSignMovieClip._y = -25;
      this._appleParticles = new Array(this._size);
      this._tallyAppleMovieClips = new Array(this._size);
      this._tallyAppleShadowMovieClips = new Array(this._size);
      var _loc4_ = 0;
      var _loc2_;
      while(_loc4_ < this._size)
      {
         this._tallyAppleShadowMovieClips[_loc4_] = this._container.createEmptyMovieClip("tallyAppleShadowHolderMC_apple" + _loc4_ + "_" + id,this._container.getNextHighestDepth());
         this._tallyAppleShadowMovieClips[_loc4_].attachMovie(_LIBRARY_ID_TALLY_APPLE_SHADOW,"tallyAppleShadowMC_apple" + _loc4_ + "_" + id,this._tallyAppleShadowMovieClips[_loc4_].getNextHighestDepth());
         this._tallyAppleShadowMovieClips[_loc4_]._y = 60 + _loc4_ * (this._tallyAppleShadowMovieClips[0]._height + _TALLY_VERTICAL_SPACING);
         this._tallyAppleMovieClips[_loc4_] = this._container.createEmptyMovieClip("tallyAppleHolderMC_apple" + _loc4_ + "_" + id,this._container.getNextHighestDepth());
         this._tallyAppleMovieClips[_loc4_].attachMovie(_LIBRARY_ID_TALLY_APPLE,"tallyAppleMC_apple" + _loc4_ + "_" + id,this._tallyAppleMovieClips[_loc4_].getNextHighestDepth());
         this._tallyAppleMovieClips[_loc4_]._y = this._tallyAppleShadowMovieClips[_loc4_]._y;
         this._tallyAppleMovieClips[_loc4_]._visible = false;
         this._tallyAppleMovieClips[_loc4_]._xscale = this._tallyAppleMovieClips[_loc4_]._yscale = 150;
         this._appleParticles[_loc4_] = new Array(3);
         _loc2_ = 0;
         while(_loc2_ < this._appleParticles[_loc4_].length)
         {
            this._appleParticles[_loc4_][_loc2_] = this._container.createEmptyMovieClip("appleParticleHolderMC_apple" + _loc4_ + "particle" + _loc2_ + "_" + id,this._container.getNextHighestDepth());
            this._appleParticles[_loc4_][_loc2_].attachMovie("AppleParticle","appleParticleMC_apple" + _loc4_ + "particle" + _loc2_ + "_" + id,this._appleParticles[_loc4_].getNextHighestDepth());
            this._appleParticles[_loc4_][_loc2_]._visible = false;
            _loc2_ = _loc2_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      this._tallyAppleSuccessMovieClips = new Array(this._size);
      _loc4_ = 0;
      while(_loc4_ < this._tallyAppleSuccessMovieClips.length)
      {
         this._tallyAppleSuccessMovieClips[_loc4_] = this._container.createEmptyMovieClip("tallyAppleSuccessHolderMC_" + _loc4_,this._container.getNextHighestDepth());
         this._tallyAppleSuccessMovieClips[_loc4_].attachMovie(_LIBRARY_ID_TALLY_APPLE_FULL,"tallyAppleSuccessMC_" + _loc4_,this._tallyAppleSuccessMovieClips[_loc4_].getNextHighestDepth());
         this._tallyAppleSuccessMovieClips[_loc4_]._visible = false;
         this._tallyAppleSuccessMovieClips[_loc4_]._y = this._tallyAppleShadowMovieClips[_loc4_]._y;
         _loc4_ = _loc4_ + 1;
      }
      this._tallyAppleSuccessShakeCounters = new Array(this._size);
      _loc4_ = 0;
      while(_loc4_ < this._tallyAppleSuccessShakeCounters.length)
      {
         this._tallyAppleSuccessShakeCounters[_loc4_] = 0;
         _loc4_ = _loc4_ + 1;
      }
      this._tweenManager = new code.AppleBobbing.utils.FrameTweenManager(this._container,1);
      this._container.onEnterFrame = mx.utils.Delegate.create(this,this.shakeApples);
   }
   function animationsRemain()
   {
      return this._tweenManager.animationsExist();
   }
   function clear()
   {
      this._currentTally = 0;
      var _loc2_ = 0;
      while(_loc2_ < this._tallyAppleMovieClips.length)
      {
         this._tallyAppleMovieClips[_loc2_]._visible = false;
         _loc2_ = _loc2_ + 1;
      }
   }
   function increment(activeAppleLocation)
   {
      if(this._currentTally >= this._size)
      {
         return undefined;
      }
      this._tallyAppleMovieClips[this._currentTally]._x = activeAppleLocation.x - this._container._x;
      this._tallyAppleMovieClips[this._currentTally]._y = activeAppleLocation.y - this._container._y;
      this._tallyAppleMovieClips[this._currentTally]._visible = true;
      this._tallyAppleSuccessMovieClips[this._currentTally]._x = this._tallyAppleMovieClips[this._currentTally]._x;
      this._tallyAppleSuccessMovieClips[this._currentTally]._y = this._tallyAppleMovieClips[this._currentTally]._y;
      this._tallyAppleSuccessShakeCounters[this._currentTally] = _SHAKE_TIME;
      var _loc2_ = 0;
      while(_loc2_ < this._appleParticles[this._currentTally].length)
      {
         this._appleParticles[this._currentTally][_loc2_]._rotation = 200 + _loc2_ * 20;
         this._appleParticles[this._currentTally][_loc2_]._x = this._tallyAppleMovieClips[this._currentTally]._x + Math.sin(this._appleParticles[this._currentTally][_loc2_]._rotation * 3.141592653589793 / 180) * (0.5 * this._APPLE_PARTICLE_HEIGHT);
         this._appleParticles[this._currentTally][_loc2_]._y = this._tallyAppleMovieClips[this._currentTally]._y - Math.cos(this._appleParticles[this._currentTally][_loc2_]._rotation * 3.141592653589793 / 180) * (0.5 * this._APPLE_PARTICLE_HEIGHT);
         this._appleParticles[this._currentTally][_loc2_]._alpha = 100;
         this._appleParticles[this._currentTally][_loc2_]._visible = true;
         _loc2_ = _loc2_ + 1;
      }
      this._currentTally = this._currentTally + 1;
   }
   function shakeApples()
   {
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this._size)
      {
         if(this._tallyAppleSuccessShakeCounters[_loc2_] > 0)
         {
            if(0 == this._tallyAppleSuccessShakeCounters[_loc2_] % 2)
            {
               this._tallyAppleMovieClips[_loc2_]._x = this._tallyAppleSuccessMovieClips[_loc2_]._x + code.AppleBobbing.utils.RandomGenerator.randomInteger(-2,2);
               this._tallyAppleMovieClips[_loc2_]._y = this._tallyAppleSuccessMovieClips[_loc2_]._y + code.AppleBobbing.utils.RandomGenerator.randomInteger(-2,2);
            }
            this._tallyAppleSuccessShakeCounters[_loc2_]--;
            if(0 == this._tallyAppleSuccessShakeCounters[_loc2_])
            {
               this._tallyAppleMovieClips[_loc2_]._x = this._tallyAppleSuccessMovieClips[_loc2_]._x;
               this._tallyAppleMovieClips[_loc2_]._y = this._tallyAppleSuccessMovieClips[_loc2_]._y;
               this._tweenManager.addTween(this._tallyAppleMovieClips[_loc2_],code.AppleBobbing.utils.FrameTweenManager.TWEEN_TYPE_TRANSLATE,new Array(new flash.geom.Point(this._tallyAppleShadowMovieClips[_loc2_]._x,this._tallyAppleShadowMovieClips[_loc2_]._y),20));
            }
         }
         _loc3_ = 0;
         while(_loc3_ < this._appleParticles[_loc2_].length)
         {
            if(this._appleParticles[_loc2_][_loc3_]._visible)
            {
               this._appleParticles[_loc2_][_loc3_]._alpha -= 5;
               if(this._appleParticles[_loc2_][_loc3_]._alpha <= 0)
               {
                  this._appleParticles[_loc2_][_loc3_]._visible = false;
               }
               else
               {
                  this._appleParticles[_loc2_][_loc3_]._x += Math.cos(this._appleParticles[_loc2_][_loc3_]._rotation * 3.141592653589793 / 180) * this._APPLE_PARTICLE_SPEED;
                  this._appleParticles[_loc2_][_loc3_]._y += Math.sin(this._appleParticles[_loc2_][_loc3_]._rotation * 3.141592653589793 / 180) * this._APPLE_PARTICLE_SPEED;
               }
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
