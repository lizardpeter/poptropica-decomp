class DragonPlant extends MovieClip
{
   var stems;
   function DragonPlant()
   {
      super();
   }
   function init()
   {
      var _loc2_ = 0;
      this.stems = [];
      while(this["stem" + _loc2_] != null)
      {
         this.stems[_loc2_] = this["stem" + _loc2_];
         this.stems[_loc2_].init();
         this.stems[_loc2_].doStart();
         _loc2_ = _loc2_ + 1;
      }
   }
   function doStart()
   {
      var _loc2_ = this.stems.length - 1;
      while(_loc2_ >= 0)
      {
         this.stems[_loc2_].doStart();
         _loc2_ = _loc2_ - 1;
      }
   }
   function doStop()
   {
      var _loc2_ = 0;
      while(_loc2_ < this.stems.length)
      {
         this.stems[_loc2_].doStop();
         _loc2_ = _loc2_ + 1;
      }
   }
}
