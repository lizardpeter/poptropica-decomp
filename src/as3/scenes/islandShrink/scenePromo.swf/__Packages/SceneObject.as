class SceneObject extends VelocityModifier
{
   function SceneObject(asset, friction) /*: 5 4 3 */
   {
      super(asset, 0, new flash.geom.Point(0, 0));
      if(this.mAsset.art)
      {
         com.poptropica.models.PopModelConst.__get__gameplayMC().convertToBitmap(this.mAsset.art);
      }
      this.mFriction = friction;
      this.MAX_USES = 0;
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
         _loc3_ = super.__get__player().__get__velocity();
         this.mEffect.x = _loc3_.x *= -this.mFriction;
         this.mEffect.y = _loc3_.y *= -this.mFriction;
         _loc4_ = -1;
         if(super.__get__player().__get__asset()._x > this.mAsset._x)
         {
            _loc4_ = 1;
         }
         super.fire();
         super.addPoints(true);
         return true;
      }
      return false;
   }
}
