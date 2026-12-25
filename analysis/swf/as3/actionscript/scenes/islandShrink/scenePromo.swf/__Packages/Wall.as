class Wall extends VelocityModifier
{
   var mFriction;
   function Wall(asset, friction)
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
         this.mFireCooldown = 31;
         _loc3_ = super.player.velocity;
         _loc3_.x *= - this.mFriction;
         super.player.velocity = _loc3_;
      }
      return Boolean(super.active);
   }
}
