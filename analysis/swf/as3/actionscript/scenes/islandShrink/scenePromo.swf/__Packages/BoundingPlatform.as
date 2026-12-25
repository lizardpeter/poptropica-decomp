class BoundingPlatform extends VelocityModifier
{
   var MAX;
   var MIN;
   var mFriction;
   function BoundingPlatform(min, max, friction)
   {
      super(null,0,new flash.geom.Point(0,0));
      this.MIN = min;
      this.MAX = max;
      this.mFriction = friction;
   }
   function checkPlayerHit()
   {
      var _loc3_ = false;
      var _loc4_ = super.player.velocity;
      if(super.player.asset._y > this.MAX)
      {
         _loc3_ = true;
         super.player.asset._y = this.MAX;
      }
      else if(super.player.asset._y < this.MIN)
      {
         _loc3_ = true;
         super.player.asset._y = this.MIN;
      }
      if(_loc3_)
      {
         _loc4_.y *= - this.mFriction;
         super.player.velocity = _loc4_;
      }
      return _loc3_;
   }
}
