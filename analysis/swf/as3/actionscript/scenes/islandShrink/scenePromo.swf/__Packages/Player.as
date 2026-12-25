class Player extends Mover
{
   var mAsset;
   var mInitEnterFrame;
   var mInitPress;
   var mVelocity;
   var SCALE = 60;
   var MIN_BLUR_SPEED = 10;
   function Player(asset)
   {
      super(asset);
      super.lock = true;
      this.mInitEnterFrame = asset.onEnterFrame;
      this.mInitPress = asset._parent.onPress;
   }
   function stopEnterFrame()
   {
      delete this.mAsset.onEnterFrame;
      delete this.asset._parent.onPress;
      this.mAsset.avatar.gotoAndStop("roll");
      this.mAsset._xscale = - this.SCALE;
      this.mAsset._yscale = this.SCALE;
      this.mAsset.charScale = this.SCALE;
   }
   function update()
   {
      if(!super.lock)
      {
         super.update();
         if(this.mVelocity.x < 0 && this.mAsset._xscale < 0)
         {
            this.mAsset._xscale = this.SCALE;
         }
         else if(this.mVelocity.x > 0 && this.mAsset._xscale > 0)
         {
            this.mAsset._xscale = - this.SCALE;
         }
         this.mAsset.avatar._rotation -= Math.abs(this.mVelocity.x);
      }
      return Boolean(super.lock);
   }
   function restoreEnterFrame()
   {
      this.mAsset.onEnterFrame = this.mInitEnterFrame;
      this.mAsset._parent.onPress = this.mInitPress;
   }
}
