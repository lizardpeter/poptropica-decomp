class Girders extends MovieClip
{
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
      for(var _loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         _loc3_ = this["girder" + _loc2_];
         _loc3_._rotation = _loc3_.maxR;
      }
   }
   function doRepair(life)
   {
      var _loc5_ = life % 25 / 25;
      var _loc4_ = Math.floor((100 - life) / 25);
      var _loc3_ = undefined;
      for(var _loc2_ = 3; _loc2_ > _loc4_; _loc2_--)
      {
         _loc3_ = this["girder" + _loc2_];
         _loc3_._rotation = _loc3_.minR;
      }
      _loc3_ = this["girder" + _loc4_];
      _loc3_._rotation = _loc3_.maxR + _loc5_ * (_loc3_.minR - _loc3_.maxR);
   }
}
