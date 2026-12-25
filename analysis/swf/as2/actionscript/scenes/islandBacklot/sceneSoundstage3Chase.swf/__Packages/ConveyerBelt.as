class ConveyerBelt extends MovieClip
{
   var gears;
   var DEG_PER_RAD = 57.29577951308232;
   function ConveyerBelt()
   {
      super();
   }
   function init()
   {
      var _loc3_ = 0;
      var _loc2_ = this["gear" + _loc3_];
      this.gears = [];
      while(_loc2_ != null)
      {
         this.gears.push(_loc2_);
         _loc3_ = _loc3_ + 1;
         _loc2_ = this["gear" + _loc3_];
      }
   }
   function update(vx)
   {
      var _loc3_ = this.DEG_PER_RAD * vx / 64;
      var _loc2_ = this.gears.length - 1;
      while(_loc2_ >= 0)
      {
         this.gears[_loc2_]._rotation += _loc3_;
         _loc2_ = _loc2_ - 1;
      }
   }
}
