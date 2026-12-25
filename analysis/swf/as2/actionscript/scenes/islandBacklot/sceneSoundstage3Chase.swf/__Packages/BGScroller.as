class BGScroller extends MovieClip
{
   var clips;
   function BGScroller()
   {
      super();
   }
   function init(vectorArt, trans)
   {
      var _loc4_ = new flash.display.BitmapData(vectorArt._width,vectorArt._height,trans,0);
      _loc4_.draw(vectorArt);
      var _loc3_ = this.createEmptyMovieClip("scroll1",this.getNextHighestDepth());
      _loc3_.attachBitmap(_loc4_,1,null,true);
      _loc3_._x = vectorArt._x;
      _loc3_._y = vectorArt._y;
      var _loc5_ = this.createEmptyMovieClip("scroll2",this.getNextHighestDepth());
      _loc5_.attachBitmap(_loc4_,1,null,true);
      _loc5_._x = _loc3_._x + _loc4_.width;
      _loc5_._y = _loc3_._y;
      this.clips = [_loc3_,_loc5_];
      vectorArt.swapDepths(vectorArt._parent.getNextHighestDepth());
      vectorArt.removeMovieClip();
   }
   function update(vx)
   {
      var _loc3_ = this.clips[0];
      _loc3_._x += vx;
      var _loc2_ = 1;
      while(_loc2_ < this.clips.length)
      {
         this.clips[_loc2_]._x = _loc3_._x + _loc2_ * _loc3_._width;
         _loc2_ = _loc2_ + 1;
      }
      if(vx < 0)
      {
         if(_loc3_._x < - _loc3_._width)
         {
            this.clips.shift();
            _loc3_._x = this.clips[this.clips.length - 1]._x + _loc3_._width;
            this.clips.push(_loc3_);
         }
      }
      else
      {
         _loc3_ = this.clips[this.clips.length - 1];
         if(_loc3_._x > 640)
         {
            this.clips.pop();
            _loc3_._x = this.clips[0]._x - _loc3_._width;
            this.clips.unshift(_loc3_);
         }
      }
   }
}
