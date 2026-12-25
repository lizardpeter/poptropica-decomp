class CollapsibleElement extends Mover
{
   var mAsset;
   var mMass;
   var mRotationMultiplier;
   var mVelocity;
   var mActive = false;
   function CollapsibleElement(asset, mass)
   {
      super(asset);
      this.mMass = mass;
      this.mRotationMultiplier = utils.Utils.getRandomNumber(0.25,2);
   }
   function checkHit(clip)
   {
      return clip.hitTest(this.mAsset);
   }
   function update()
   {
      var _loc3_ = super.update();
      if(!_loc3_)
      {
         this.mAsset._rotation += this.mVelocity.x * this.mRotationMultiplier;
      }
      return _loc3_;
   }
   function set velocity(v)
   {
      v.x *= 1 - this.mMass;
      v.y *= 1 - this.mMass;
      v.x += utils.Utils.getRandomNumber((- v.x) * 0.3,v.x * 0.3);
      v.y += utils.Utils.getRandomNumber((- v.y) * 0.3,v.y * 0.3);
      super.velocity = v;
   }
   function set active(isActive)
   {
      this.mActive = isActive;
   }
   function get active()
   {
      return this.mActive;
   }
}
