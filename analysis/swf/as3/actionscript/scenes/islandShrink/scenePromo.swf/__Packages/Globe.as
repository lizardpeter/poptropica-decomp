class Globe extends SceneObject
{
   var dispatchEvent;
   var mAsset;
   var mEffect;
   var mMinItemVelocity;
   var mParticleContainer;
   var mPreciseHitDetection;
   var mRockingDirection;
   var ROCKING_BASE_VELOCITY = 2.5;
   var mRocking = false;
   var mRockingVelocity = 0;
   var mRockingCurrentVelocity = 0;
   var mSpraying = false;
   var PARTICLE_ASSET = "sodaDrop";
   var REWARD_ITEM = 3219;
   var mCanHit = true;
   var REWARD_POINTS = 100000;
   var mBreakable = false;
   var mAllowSparkle = true;
   function Globe(asset, breakable)
   {
      super(asset,0.9);
      this.mBreakable = breakable;
      var _loc3_ = asset._parent.getNextHighestDepth();
      this.mParticleContainer = asset._parent.createEmptyMovieClip("particleContainer" + _loc3_,_loc3_);
      this.mPreciseHitDetection = true;
      this.mMinItemVelocity = this.ROCKING_BASE_VELOCITY * 5;
      this.beginSparkle();
   }
   function checkPlayerHit()
   {
      if(!this.mCanHit)
      {
         return undefined;
      }
      super.active = super.checkPlayerHit();
      var _loc3_;
      if(super.active)
      {
         _loc3_ = -1;
         if(super.player.asset._x > this.mAsset._x)
         {
            _loc3_ = 1;
         }
         this.beginRock(_loc3_,- this.mEffect.x);
      }
      return Boolean(super.active);
   }
   function update()
   {
      super.update();
      if(this.mRocking)
      {
         this.rock();
      }
   }
   function beginSparkle()
   {
      for(var _loc2_ in this.mAsset)
      {
         if(this.mAsset[_loc2_].type == "sparkle")
         {
            this.doSparkle(this.mAsset[_loc2_]);
         }
      }
   }
   function doSparkle(clip)
   {
      if(!this.mAllowSparkle)
      {
         return undefined;
      }
      clip._xscale = clip._yscale = clip._alpha = 0;
      if(Math.random() > 0.7)
      {
         caurina.transitions.Tweener.addTween(clip,{transition:"easeInOutSine",time:2,_rotation:utils.Utils.getRandomNumber(500,2000)});
         caurina.transitions.Tweener.addTween(clip,{transition:"easeInSine",_alpha:100,_xscale:100,_yscale:100,time:1});
         caurina.transitions.Tweener.addTween(clip,{transition:"easeOutSine",delay:1,_alpha:0,_xscale:0,_yscale:0,time:1,onComplete:Delegate.create(this,this.doSparkle,clip)});
      }
      else
      {
         _global.setTimeout(Delegate.create(this,this.doSparkle,clip),3000);
      }
   }
   function beginRock(direction, xVelocity)
   {
      this.mRocking = true;
      if(Math.abs(xVelocity) / 10 > this.ROCKING_BASE_VELOCITY)
      {
         this.mRockingVelocity = this.ROCKING_BASE_VELOCITY;
      }
      else
      {
         this.mRockingVelocity = Math.abs(xVelocity) / 10;
      }
      if(this.mRockingVelocity > this.ROCKING_BASE_VELOCITY * 0.5 && this.mBreakable)
      {
         this.spray();
         this.spray();
         this.spray();
         this.spray();
         this.mBreakable = false;
         this.mCanHit = false;
         this.mAllowSparkle = false;
         this.dispatchEvent({type:"CheckItem",item:this.REWARD_ITEM});
         super.addPoints(false,this.REWARD_POINTS);
      }
      this.mRockingDirection = - direction;
   }
   function rock()
   {
      var _loc2_ = 0.5;
      if(this.mRockingDirection > 0 && (this.mRockingCurrentVelocity >= this.mRockingVelocity && this.mAsset._rotation >= 0) || this.mRockingDirection < 0 && (this.mRockingCurrentVelocity <= - this.mRockingVelocity && this.mAsset._rotation <= 0))
      {
         this.mRockingVelocity *= 0.7;
         this.mRockingDirection = - this.mRockingDirection;
      }
      else
      {
         if(this.mRockingVelocity < 0.4)
         {
            this.mAsset._rotation = 0;
            this.mRockingCurrentVelocity = 0;
            this.mRocking = false;
            return undefined;
         }
         if(this.mRockingDirection > 0 && this.mRockingCurrentVelocity < this.mRockingVelocity || this.mRockingDirection < 0 && this.mRockingCurrentVelocity > - this.mRockingVelocity)
         {
            this.mRockingCurrentVelocity += _loc2_ * this.mRockingDirection;
         }
         this.mAsset._rotation += this.mRockingCurrentVelocity;
      }
   }
   function spray()
   {
      this.createParticle();
      for(var _loc2_ in this.mParticleContainer)
      {
         this.updateParticle(this.mParticleContainer[_loc2_]);
      }
   }
   function createParticle()
   {
      var _loc2_ = 5;
      var _loc5_ = new flash.geom.Point(this.mAsset._x + this.mAsset.particleTarget._x,this.mAsset._y + this.mAsset.particleTarget._y);
      var _loc11_ = _loc5_.x + utils.Utils.getRandomNumber(- _loc2_,_loc2_);
      var _loc10_ = _loc5_.y + utils.Utils.getRandomNumber(- _loc2_,_loc2_);
      var _loc4_ = utils.Utils.getRandomNumber(25,40);
      var _loc6_ = this.mParticleContainer.getNextHighestDepth();
      var _loc3_ = this.mParticleContainer.attachMovie(this.PARTICLE_ASSET,this.PARTICLE_ASSET + _loc6_,_loc6_,{_x:_loc11_,_y:_loc10_,_xscale:_loc4_,_yscale:_loc4_});
      var _loc7_ = utils.Utils.getRandomNumber(20,35);
      var _loc9_ = Math.sin(this.mAsset._rotation * 3.141592653589793 / 180) * _loc7_;
      var _loc8_ = Math.cos(this.mAsset._rotation * 3.141592653589793 / 180) * _loc7_ * -1;
      _loc3_.velX = _loc9_ + utils.Utils.getRandomNumber(-5,5);
      _loc3_.velY = _loc8_ + utils.Utils.getRandomNumber(-5,5);
   }
   function updateParticle(clip)
   {
      var _loc2_ = 2.2;
      clip._x += clip.velX;
      clip._y += clip.velY;
      clip.velY += _loc2_;
      clip._alpha -= 2;
      clip._xscale -= 1;
      clip._yscale -= 1;
      if(clip._alpha < 0)
      {
         clip.removeMovieClip();
      }
   }
}
