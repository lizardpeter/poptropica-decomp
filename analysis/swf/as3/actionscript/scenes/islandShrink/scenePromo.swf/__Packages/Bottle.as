class Bottle extends SceneObject
{
   var dispatchEvent;
   var mAsset;
   var mEffect;
   var mMinItemVelocity;
   var mParticleContainer;
   var mPreciseHitDetection;
   var mRockingDirection;
   var mUseCount;
   var ROCKING_BASE_VELOCITY = 2.5;
   var mRocking = false;
   var mRockingVelocity = 0;
   var mRockingCurrentVelocity = 0;
   var mSpraying = false;
   var PARTICLE_ASSET = "sodaDrop";
   function Bottle(asset, friction)
   {
      super(asset,friction);
      var _loc3_ = asset._parent.getNextHighestDepth();
      this.mParticleContainer = asset._parent.createEmptyMovieClip("particleContainer" + _loc3_,_loc3_);
      this.mPreciseHitDetection = true;
      this.mMinItemVelocity = 1000;
   }
   function checkPlayerHit()
   {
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
      if(super.update())
      {
         if(this.mRocking)
         {
            this.rock();
         }
         if(this.mSpraying)
         {
            this.spray();
         }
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
      if(this.mRockingVelocity > this.ROCKING_BASE_VELOCITY * 0.5)
      {
         this.mSpraying = true;
         this.mAsset.cap._visible = false;
         if(this.mAsset.item && this.mUseCount == 1)
         {
            this.dispatchEvent({type:"CheckItem",item:this.mAsset.item});
         }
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
      var _loc3_ = new flash.geom.Point(this.mAsset._x + this.mAsset.particleTarget._x,this.mAsset._y + this.mAsset.particleTarget._y);
      var _loc6_ = Math.sin(this.mAsset._rotation * 3.141592653589793 / 180);
      _loc3_.x += _loc6_ * 200;
      var _loc12_ = _loc3_.x + utils.Utils.getRandomNumber(- _loc2_,_loc2_);
      var _loc11_ = _loc3_.y + utils.Utils.getRandomNumber(- _loc2_,_loc2_);
      var _loc5_ = utils.Utils.getRandomNumber(25,40);
      var _loc7_ = this.mParticleContainer.getNextHighestDepth();
      var _loc4_ = this.mParticleContainer.attachMovie(this.PARTICLE_ASSET,this.PARTICLE_ASSET + _loc7_,_loc7_,{_x:_loc12_,_y:_loc11_,_xscale:_loc5_,_yscale:_loc5_});
      var _loc8_ = utils.Utils.getRandomNumber(20,35);
      var _loc10_ = _loc6_ * _loc8_;
      var _loc9_ = Math.cos(this.mAsset._rotation * 3.141592653589793 / 180) * _loc8_ * -1;
      _loc4_.velX = _loc10_ + utils.Utils.getRandomNumber(-5,5);
      _loc4_.velY = _loc9_ + utils.Utils.getRandomNumber(-5,5);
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
