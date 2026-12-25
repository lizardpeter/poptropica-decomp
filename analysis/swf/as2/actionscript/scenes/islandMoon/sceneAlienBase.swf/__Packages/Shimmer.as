class Shimmer extends MovieClip
{
   var arr;
   var onEnterFrame;
   var sparks;
   var timer;
   var radius = 67.5;
   var gravity = -0.1;
   var cnt = 1;
   function Shimmer()
   {
      super();
   }
   function doStart()
   {
      this.arr = [new flash.filters.GlowFilter(16777215,1,12,12,3,3)];
      this.sparks = [];
      this.timer = 0;
      this.onEnterFrame = this.doAnimate;
   }
   function doCollect()
   {
      var _loc2_ = 6.283185307179586 * Math.random();
      this.makeSpark(this.radius * Math.cos(_loc2_),this.radius * Math.sin(_loc2_));
   }
   function doAnimate()
   {
      this.timer++;
      var _loc2_;
      var _loc4_;
      var _loc3_;
      if(this.timer < 0)
      {
         this.doCollect();
      }
      else
      {
         _loc4_ = this.sparks.length - 1;
         _loc3_ = _loc4_;
         while(_loc3_ >= 0)
         {
            _loc2_ = this.sparks[_loc3_];
            _loc2_.vy += this.gravity;
            _loc2_._y += _loc2_.vy;
            if(_loc2_._y < -400)
            {
               this.sparks[_loc3_] = this.sparks[_loc4_];
               this.sparks.length = _loc4_--;
               _loc2_.removeMovieClip();
            }
            _loc3_ = _loc3_ - 1;
         }
         if(this.timer < 200)
         {
            this.doCollect();
            this.doCollect();
         }
         else if(this.sparks.length == 0)
         {
            delete this.onEnterFrame;
            this._parent.shimmerDone();
            this.removeMovieClip();
         }
      }
   }
   function makeSpark(sx, sy)
   {
      var _loc2_ = this.createEmptyMovieClip("s" + this.cnt,this.cnt++);
      _loc2_._x = sx;
      _loc2_._y = sy;
      _loc2_.vy = 0;
      _loc2_.beginFill(16777215,100);
      _loc2_.moveTo(-2,-2);
      _loc2_.lineTo(2,-2);
      _loc2_.lineTo(2,2);
      _loc2_.lineTo(-2,2);
      _loc2_.endFill();
      _loc2_._rotation = 20 + 60 * Math.random();
      _loc2_._xscale = _loc2_._yscale = 80 + 40 * Math.random();
      _loc2_.filters = this.arr;
      this.sparks.push(_loc2_);
      return _loc2_;
   }
}
