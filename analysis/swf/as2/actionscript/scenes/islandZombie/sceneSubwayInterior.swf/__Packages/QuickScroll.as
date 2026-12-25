class QuickScroll
{
   var base;
   var bitW;
   var bitmap;
   var clips;
   var viewW;
   var vx = 0;
   var ax = 0;
   function QuickScroll(container, bm, vw, dx)
   {
      this.base = container;
      this.bitmap = bm;
      this.bitW = this.bitmap.width;
      this.viewW = vw;
      this.initClips(2,dx);
   }
   function doStart(a)
   {
      if(a != null)
      {
         this.ax = a;
      }
      this.base.onEnterFrame = mx.utils.Delegate.create(this,this.doScroll);
   }
   function doStop()
   {
      this.vx = this.ax = 0;
      delete this.base.onEnterFrame;
   }
   function doScroll()
   {
      this.vx += this.ax;
      var _loc3_;
      var _loc4_ = this.clips[0];
      _loc4_._x += this.vx;
      var _loc5_ = this.clips.length;
      var _loc2_ = 1;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = this.clips[_loc2_];
         _loc3_._x = _loc4_._x + this.bitW - 1;
         _loc4_ = _loc3_;
         _loc2_ = _loc2_ + 1;
      }
      if(this.vx < 0)
      {
         _loc3_ = this.clips[0];
         if(_loc3_._x + this.bitW < 0)
         {
            _loc3_._x = this.clips[_loc5_ - 1]._x + this.bitW;
            this.clips.shift();
            this.clips.push(_loc3_);
         }
      }
      else
      {
         _loc3_ = this.clips[_loc5_ - 1];
         if(_loc3_._x > this.viewW)
         {
            _loc3_._x = this.clips[0]._x - this.bitW;
            this.clips.pop();
            this.clips.unshift(_loc3_);
         }
      }
   }
   function initClips(count, dx)
   {
      this.clips = new Array(count);
      var _loc3_ = 0;
      var _loc5_ = this.base.createEmptyMovieClip("mc0",this.base.getNextHighestDepth());
      _loc5_._x = dx;
      _loc5_._y = 0;
      _loc5_.attachBitmap(this.bitmap,1,null,true);
      this.clips[0] = _loc5_;
      var _loc4_ = true;
      var _loc2_;
      _loc3_ = 1;
      while(_loc3_ < count)
      {
         _loc2_ = this.base.createEmptyMovieClip("mc" + _loc3_,this.base.getNextHighestDepth());
         _loc2_._x = _loc5_._x + this.bitW - 1;
         _loc2_._y = 0;
         if(_loc4_ == true)
         {
            _loc2_.createEmptyMovieClip("inv",1);
            _loc2_.inv._x = this.bitW;
            _loc2_.inv._xscale = -100;
            _loc2_.inv.attachBitmap(this.bitmap,1,null,true);
         }
         else
         {
            _loc2_.attachBitmap(this.bitmap,1,null,true);
         }
         _loc4_ = !_loc4_;
         this.clips[_loc3_] = _loc2_;
         _loc5_ = _loc2_;
         _loc3_ = _loc3_ + 1;
      }
   }
}
