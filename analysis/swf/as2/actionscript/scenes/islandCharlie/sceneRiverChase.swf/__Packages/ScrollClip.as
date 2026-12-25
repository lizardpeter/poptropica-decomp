class ScrollClip extends MovieClip
{
   var plats;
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
      var _loc3_;
      var _loc2_ = this.plats.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.plats[_loc2_];
         if(_loc3_.funcName == "platformHit")
         {
            _loc3_.myClip = this;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function moveX(dx)
   {
      this._x += dx;
      var _loc2_ = this.plats.length - 1;
      while(_loc2_ >= 0)
      {
         this.plats[_loc2_]._x = this._x + this.plats[_loc2_].dx;
         _loc2_ = _loc2_ - 1;
      }
   }
   function doDelete()
   {
      var _loc2_ = this.plats.length - 1;
      while(_loc2_ >= 0)
      {
         this.plats[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ - 1;
      }
      this.removeMovieClip();
   }
   function getPlats()
   {
      return this.plats;
   }
}
