class Balloon extends SceneObject
{
   var mPeriod = 0;
   function Balloon(asset, friction)
   {
      super(asset, friction);
      this.mPreciseHitDetection = true;
      this.mMinItemVelocity = 25;
      this.mMover = new Mover(asset);
      this.mMover.__set__gravity(0);
   }
   function checkPlayerHit()
   {
      super.__set__active(super.checkPlayerHit());
      if(super.__get__active())
      {
         _loc3_ = super.__get__player().__get__velocity();
         this.mMover.__set__velocity(new flash.geom.Point(-_loc3_.x, -_loc3_.y));
      }
      return Boolean(super.__get__active());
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
