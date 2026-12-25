class TrackGroup extends MovieClip
{
   var bgVector;
   var objects;
   var onEnterFrame;
   function TrackGroup()
   {
      super();
   }
   function init()
   {
      this.objects = [];
      var _loc2_;
      for(var _loc3_ in this)
      {
         if(typeof this[_loc3_] == "movieclip")
         {
            if(_loc3_ != "endPoint")
            {
               _loc2_ = this[_loc3_];
               this.objects.push(_loc2_);
            }
         }
      }
      if(this.bgVector != null)
      {
         this.initBg();
      }
      this.onEnterFrame = this.initShootable;
   }
   function initShootable()
   {
      var _loc3_ = this._parent.getShootable();
      var _loc2_ = this.objects.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.objects[_loc2_].canShoot == true)
         {
            _loc3_.push(this.objects[_loc2_]);
         }
         _loc2_ = _loc2_ - 1;
      }
      delete this.onEnterFrame;
   }
   function initBg()
   {
      var _loc3_ = new flash.display.BitmapData(bgVector._width,bgVector._height,true,16777215);
      var _loc2_ = this.createEmptyMovieClip("bg",1);
      _loc2_._x = bgVector._x;
      _loc2_._y = bgVector._y;
      _loc2_.swapDepths(bgVector);
      _loc2_.attachBitmap(_loc3_,1,"always",true);
      bgVector._visible = false;
   }
}
