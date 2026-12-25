class entity.SnakeSegment extends entity.EnemyShip
{
   var intersection = false;
   var size = 13;
   var _dieDelay = 3;
   function SnakeSegment(container, x, y, asset) /*: 7 5 6 4 3 */
   {
      super(container, x, y, asset);
      this.type = "snake";
   }
   function init()
   {
      super.init();
   }
   function delayDie()
   {
      this.dieing = true;
   }
   function die()
   {
      if(this.childSegment != null)
      {
         this.childSegment.delayDie();
      }
      this.childSegment = null;
      super.die();
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      var _loc3_ = [100, 100, 150, 200];
      super.setLevelColor(_loc2_.art.color);
      utils.ImageUtils.convertToBitmap(_loc2_.art);
      return _loc2_;
   }
   function update()
   {
      var _loc4_ = super.__get__mover().__get__x() - this.target.__get__x();
      var _loc3_ = super.__get__mover().__get__y() - this.target.__get__y();
      var _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      if(_loc5_ > this.size)
      {
         _loc4_ /= _loc5_;
         _loc3_ /= _loc5_;
         _loc4_ *= this.size;
         _loc3_ *= this.size;
         super.__get__mover().__set__x(this.target.__get__x() + _loc4_);
         super.__get__mover().__set__y(this.target.__get__y() + _loc3_);
      }
      super.__get__mover().snapRotationToPosition(this.target.__get__x(), this.target.__get__y());
      super.update();
      if(this.dieing)
      {
         if(this._dieDelay > 0)
         {
            this._dieDelay--;
         }
         else
         {
            this.die();
         }
      }
   }
}
