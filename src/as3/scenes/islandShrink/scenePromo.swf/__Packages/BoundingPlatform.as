class BoundingPlatform extends VelocityModifier
{
   function BoundingPlatform(min, max, friction) /*: 6 4 3 5 */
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
      if(super.__get__player().__get__asset()._y > this.MAX)
      {
         _loc3_ = true;
         super.__get__player().__get__asset()._y = this.MAX;
      }
      else if(super.__get__player().__get__asset()._y < this.MIN)
      {
         _loc3_ = true;
         super.__get__player().__get__asset()._y = this.MIN;
      }
      if(_loc3_)
      {
         _loc4_.y *= -this.mFriction;
         super.__get__player().__set__velocity(_loc4_);
      }
      return _loc3_;
   }
}
