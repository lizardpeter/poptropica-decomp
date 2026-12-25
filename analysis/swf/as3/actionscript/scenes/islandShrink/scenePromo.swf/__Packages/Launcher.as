class Launcher extends VelocityModifier
{
   var BASE_POWER;
   var MAX_USES;
   var mAsset;
   var mEffect;
   var mFireCooldown;
   var mPosition;
   var mPower;
   var mRotate;
   var mMaxPowerCounter = 0;
   var mStage = 0;
   var mPowerDown = false;
   function Launcher(asset, power)
   {
      super(asset,power,new flash.geom.Point(0,0));
      asset._alpha = 100;
      this.mRotate = new MouseRotate(asset,asset.target,5);
      this.mAsset.meter.bar._yscale = 0;
      this.mAsset.meter._visible = false;
      this.MAX_USES = 0;
      this.mStage = 2;
   }
   function checkPlayerHit()
   {
      super.active = super.checkPlayerHit();
      if(super.active && this.mFireCooldown <= 0 && super.player.asset._visible)
      {
         super.player.asset._visible = false;
         super.player.lock = true;
         super.player.stopEnterFrame();
         super.player.position = this.mPosition;
         this.mStage = 0;
      }
      return Boolean(super.active);
   }
   function update()
   {
      super.update();
      if(super.active)
      {
         if(this.mStage == 0)
         {
            this.mRotate.update();
         }
         else if(this.mStage == 1)
         {
            this.mAsset.meter._visible = true;
            if(this.mPowerDown)
            {
               if(this.mPower > 10)
               {
                  this.mPower -= 5;
               }
               else
               {
                  this.mPower = 10;
                  this.mPowerDown = false;
               }
            }
            else if(this.mPower < 100)
            {
               this.mPower += 5;
            }
            else
            {
               this.mPower = 100;
               if(this.mMaxPowerCounter == 3)
               {
                  this.mMaxPowerCounter = 0;
                  this.mPowerDown = true;
               }
               else
               {
                  this.mMaxPowerCounter = this.mMaxPowerCounter + 1;
               }
            }
            if(this.mPower == 100)
            {
               this.mAsset.meter.border.gotoAndStop("max");
            }
            else
            {
               this.mAsset.meter.border.gotoAndStop("normal");
            }
            this.mAsset.meter.bar._yscale = this.mPower;
            this.mAsset.meter.bar.overlay._alpha = 100 - this.mPower;
         }
      }
   }
   function fire()
   {
      var _loc3_;
      var _loc5_;
      var _loc4_;
      if(super.active)
      {
         if(this.mStage == 0)
         {
            this.mStage = 1;
         }
         else if(this.mStage == 1)
         {
            this.mStage = 2;
            super.addPoints(true);
            _loc3_ = this.mPower / 100 * this.BASE_POWER;
            _loc5_ = Math.sin(this.mAsset.target._rotation * 3.141592653589793 / 180) * _loc3_;
            _loc4_ = Math.cos(this.mAsset.target._rotation * 3.141592653589793 / 180) * _loc3_ * -1;
            utils.ImageUtils.customBounceTransition(this.mAsset.target);
            this.mEffect = new flash.geom.Point(_loc5_,_loc4_);
            super.fire();
            super.active = false;
            super.player.lock = false;
            super.player.asset._visible = true;
            this.mAsset.meter.bar._yscale = 0;
            this.mAsset.meter._visible = false;
            this.mPower = 0;
         }
      }
   }
}
