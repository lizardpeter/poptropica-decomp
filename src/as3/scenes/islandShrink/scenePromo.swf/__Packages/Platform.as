class Platform extends VelocityModifier
{
   function Platform(asset, friction) /*: 5 4 3 */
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
         this.mFireCooldown = 10;
         _loc3_ = super.__get__player().__get__velocity();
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
         _loc3_.y *= -this.mFriction;
         super.__get__player().__get__asset()._y = this.mAsset._y - this.mAsset._height * 0.5;
         super.__get__player().__set__velocity(_loc3_);
      }
      return Boolean(super.__get__active());
   }
}
