class Platform extends VelocityModifier
{
   var mAsset;
   var mFireCooldown;
   var mFriction;
   function Platform(asset, friction)
   {
      super(asset,0,new flash.geom.Point(0,0));
      this.mFriction = friction;
   }
   function checkPlayerHit()
   {
      if(super.player.asset.onEnterFrame)
      {
         return false;
      }
      super.active = super.checkPlayerHit();
      var _loc3_;
      if(super.active && this.mFireCooldown <= 0)
      {
         this.mFireCooldown = 10;
         _loc3_ = super.player.velocity;
         if(Math.abs(_loc3_.x) < 3)
         {
            if(_loc3_.x > 0)
            {
               _loc3_.x += 3;
            }
            else
            {
               _loc3_.x -= 3;
            }
         }
         _loc3_.y *= - this.mFriction;
         super.player.asset._y = this.mAsset._y - this.mAsset._height * 0.5;
         super.player.velocity = _loc3_;
      }
      return Boolean(super.active);
   }
}
