class Launcher extends VelocityModifier
{
   var mMaxPowerCounter = 0;
   var mStage = 0;
   var mPowerDown = false;
   function Launcher(asset, power)
   {
      super(asset, power, new flash.geom.Point(0, 0));
      asset._alpha = 100;
      this.mRotate = new MouseRotate(asset, asset.target, 5);
      this.mAsset.meter.bar._yscale = 0;
      this.mAsset.meter._visible = false;
      this.MAX_USES = 0;
      this.mStage = 2;
   }
   function checkPlayerHit()
   {
      super.__set__active(super.checkPlayerHit());
      if(super.__get__active() && this.mFireCooldown <= 0 && super.__get__player().__get__asset()._visible)
      {
         super.__get__player().__get__asset()._visible = false;
         super.__get__player().__set__lock(true);
         super.__get__player().stopEnterFrame();
         super.__get__player().__set__position(this.mPosition);
         this.mStage = 0;
      }
      return Boolean(super.__get__active());
   }
   function update()
   {
      super.update();
      if(super.__get__active())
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
                  this.mMaxPowerCounter++;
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
      if(super.__get__active())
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
            this.mEffect = new flash.geom.Point(_loc5_, _loc4_);
            super.fire();
            super.__set__active(false);
            super.__get__player().__set__lock(false);
            super.__get__player().__get__asset()._visible = true;
            this.mAsset.meter.bar._yscale = 0;
            this.mAsset.meter._visible = false;
            this.mPower = 0;
         }
      }
   }
}
