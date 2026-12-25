class BoundingWall extends VelocityModifier
{
   function BoundingWall(min, max, friction) /*: 6 4 3 5 */
   {
      super(null, 0, new flash.geom.Point(0, 0));
      this.MIN = min;
      this.MAX = max;
      this.mFriction = friction;
   }
   function checkPlayerHit()
   {
      var _loc3_ = false;
      var _loc4_ = super.__get__player().__get__velocity();
      if(super.__get__player().__get__asset()._x > this.MAX)
      {
         _loc3_ = true;
         super.__get__player().__get__asset()._x = this.MAX;
      }
      else if(super.__get__player().__get__asset()._x < this.MIN)
      {
         _loc3_ = true;
         super.__get__player().__get__asset()._x = this.MIN;
      }
      if(_loc3_)
      {
         _loc4_.x *= -this.mFriction;
         super.__get__player().__set__velocity(_loc4_);
      }
      return _loc3_;
   }
}
