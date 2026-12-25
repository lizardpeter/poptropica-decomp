class DragonPlant extends MovieClip
{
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
         _loc2_++;
      }
   }
   function doStart()
   {
      for(var _loc2_ = this.stems.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.stems[_loc2_].doStart();
      }
   }
   function doStop()
   {
      for(var _loc2_ = 0; _loc2_ < this.stems.length; _loc2_++)
      {
         this.stems[_loc2_].doStop();
      }
   }
}
