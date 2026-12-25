class entity.SnakeSegment extends entity.EnemyShip
{
   var childSegment;
   var dieing;
   var target;
   var type;
   var intersection = false;
   var size = 13;
   var _dieDelay = 3;
   function SnakeSegment(container, x, y, asset)
   {
      super(container,x,y,asset);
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
      var _loc3_ = [100,100,150,200];
      super.setLevelColor(_loc2_.art.color);
      utils.ImageUtils.convertToBitmap(_loc2_.art);
      return _loc2_;
   }
   function update()
   {
      var _loc4_ = super.mover.x - this.target.x;
      var _loc3_ = super.mover.y - this.target.y;
      var _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
      if(_loc5_ > this.size)
      {
         _loc4_ /= _loc5_;
         _loc3_ /= _loc5_;
         _loc4_ *= this.size;
         _loc3_ *= this.size;
         super.mover.x = this.target.x + _loc4_;
         super.mover.y = this.target.y + _loc3_;
      }
      super.mover.snapRotationToPosition(this.target.x,this.target.y);
      super.update();
      if(this.dieing)
      {
         if(this._dieDelay > 0)
         {
            this._dieDelay = this._dieDelay - 1;
         }
         else
         {
            this.die();
         }
      }
   }
}
