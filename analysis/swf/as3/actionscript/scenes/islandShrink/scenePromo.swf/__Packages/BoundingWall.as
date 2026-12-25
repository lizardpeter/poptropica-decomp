class BoundingWall extends VelocityModifier
{
   var MAX;
   var MIN;
   var mFriction;
   function BoundingWall(min, max, friction)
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
      if(super.player.asset._x > this.MAX)
      {
         _loc3_ = true;
         super.player.asset._x = this.MAX;
      }
      else if(super.player.asset._x < this.MIN)
      {
         _loc3_ = true;
         super.player.asset._x = this.MIN;
      }
      if(_loc3_)
      {
         _loc4_.x *= - this.mFriction;
         super.player.velocity = _loc4_;
      }
      return _loc3_;
   }
}
