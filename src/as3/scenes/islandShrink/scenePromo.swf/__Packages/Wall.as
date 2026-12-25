class Wall extends VelocityModifier
{
   function Wall(asset, friction) /*: 5 4 3 */
   {
      super(asset, 0, new flash.geom.Point(0, 0));
      this.mFriction = friction;
   }
   function checkPlayerHit()
   {
      if(super.__get__player().__get__asset().onEnterFrame)
      {
         return false;
      }
      super.__set__active(super.checkPlayerHit());
      if(super.__get__active() && this.mFireCooldown <= 0)
      {
         this.mFireCooldown = 31;
         _loc3_ = super.__get__player().__get__velocity();
         _loc3_.x *= -this.mFriction;
         super.__get__player().__set__velocity(_loc3_);
      }
      return Boolean(super.__get__active());
   }
}
