class Girders extends MovieClip
{
   var girder0;
   var girder1;
   var girder2;
   var girder3;
   function Girders()
   {
      super();
      this.girder0.minR = this.girder0._rotation;
      this.girder0.maxR = this.girder0.minR - 40;
      this.girder1.minR = this.girder1._rotation;
      this.girder1.maxR = this.girder1.minR + 40;
      this.girder2.minR = this.girder2._rotation;
      this.girder2.maxR = this.girder2.minR + 20;
      this.girder3.minR = this.girder3._rotation;
      this.girder3.maxR = this.girder3.minR - 20;
   }
   function doUpdate(life)
   {
      var _loc5_ = life % 25 / 25;
      var _loc4_ = Math.floor((100 - life) / 25);
      var _loc3_ = this["girder" + _loc4_];
      _loc3_._rotation = _loc3_.maxR + _loc5_ * (_loc3_.minR - _loc3_.maxR);
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         _loc3_ = this["girder" + _loc2_];
         _loc3_._rotation = _loc3_.maxR;
         _loc2_ = _loc2_ + 1;
      }
   }
   function doRepair(life)
   {
      var _loc5_ = life % 25 / 25;
      var _loc4_ = Math.floor((100 - life) / 25);
      var _loc3_;
      var _loc2_ = 3;
      while(_loc2_ > _loc4_)
      {
         _loc3_ = this["girder" + _loc2_];
         _loc3_._rotation = _loc3_.minR;
         _loc2_ = _loc2_ - 1;
      }
      _loc3_ = this["girder" + _loc4_];
      _loc3_._rotation = _loc3_.maxR + _loc5_ * (_loc3_.minR - _loc3_.maxR);
   }
}
