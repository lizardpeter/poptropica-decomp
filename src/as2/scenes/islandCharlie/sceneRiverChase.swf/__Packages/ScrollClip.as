class ScrollClip extends MovieClip
{
   function ScrollClip()
   {
      super();
   }
   function init(platforms)
   {
      this.plats = platforms;
   }
   function initPlats()
   {
      var _loc3_ = undefined;
      for(var _loc2_ = this.plats.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc3_ = this.plats[_loc2_];
         if(_loc3_.funcName != "platformHit")
         {
         }
         else
         {
            _loc3_.myClip = this;
         }
      }
   }
   function moveX(dx)
   {
      this._x += dx;
      for(var _loc2_ = this.plats.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.plats[_loc2_]._x = this._x + this.plats[_loc2_].dx;
      }
   }
   function doDelete()
   {
      for(var _loc2_ = this.plats.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.plats[_loc2_].removeMovieClip();
      }
      this.removeMovieClip();
   }
   function getPlats()
   {
      return this.plats;
   }
}
