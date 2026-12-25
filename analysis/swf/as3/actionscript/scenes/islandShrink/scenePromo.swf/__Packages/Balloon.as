class Balloon extends SceneObject
{
   var mAsset;
   var mMinItemVelocity;
   var mMover;
   var mPreciseHitDetection;
   var mPeriod = 0;
   function Balloon(asset, friction)
   {
      super(asset,friction);
      this.mPreciseHitDetection = true;
      this.mMinItemVelocity = 25;
      this.mMover = new Mover(asset);
      this.mMover.gravity = 0;
   }
   function checkPlayerHit()
   {
      super.active = super.checkPlayerHit();
      var _loc3_;
      if(super.active)
      {
         _loc3_ = super.player.velocity;
         this.mMover.velocity = new flash.geom.Point(- _loc3_.x,- _loc3_.y);
      }
      return Boolean(super.active);
   }
   function update()
   {
      if(super.update())
      {
         this.mMover.update();
         this.mAsset._y += Math.sin(this.mPeriod) * 4;
         this.mPeriod += 0.1;
      }
   }
   function get hit()
   {
      return this.mAsset.hit;
   }
}
