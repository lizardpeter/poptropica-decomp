class SceneObject extends VelocityModifier
{
   var MAX_USES;
   var mAsset;
   var mEffect;
   var mFireCooldown;
   var mFriction;
   function SceneObject(asset, friction)
   {
      super(asset,0,new flash.geom.Point(0,0));
      if(this.mAsset.art)
      {
         com.poptropica.models.PopModelConst.gameplayMC.convertToBitmap(this.mAsset.art);
      }
      this.mFriction = friction;
      this.MAX_USES = 0;
   }
   function checkPlayerHit()
   {
      if(super.player.asset.onEnterFrame)
      {
         return false;
      }
      super.active = super.checkPlayerHit();
      var _loc3_;
      var _loc4_;
      if(super.active && this.mFireCooldown <= 0)
      {
         _loc3_ = super.player.velocity;
         this.mEffect.x = _loc3_.x *= - this.mFriction;
         this.mEffect.y = _loc3_.y *= - this.mFriction;
         _loc4_ = -1;
         if(super.player.asset._x > this.mAsset._x)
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
