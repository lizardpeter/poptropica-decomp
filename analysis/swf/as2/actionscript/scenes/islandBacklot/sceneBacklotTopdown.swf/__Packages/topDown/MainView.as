class topDown.MainView extends MovieClip
{
   var XMax;
   var YMax;
   var bg;
   var bgVector;
   var dots;
   var fg;
   var fgVector;
   var highView;
   var hits;
   var locations;
   var lowView;
   var midView;
   var count = 0;
   function MainView()
   {
      super();
   }
   function init(maxWidth, maxHeight)
   {
      this.bg = this.createEmptyMovieClip("bg",this.getNextHighestDepth());
      this.lowView = this.createEmptyMovieClip("lowView",this.getNextHighestDepth());
      this.midView.swapDepths(this.getNextHighestDepth());
      this.highView = this.createEmptyMovieClip("highView",this.getNextHighestDepth());
      this.fg = this.createEmptyMovieClip("fg",this.getNextHighestDepth());
      this.XMax = maxWidth;
      this.YMax = maxHeight;
      this.makeBitmap(this.bgVector,this.bg,maxWidth,maxHeight);
      this.makeBitmap(this.fgVector,this.fg,maxWidth,maxHeight,true);
      this.bgVector.swapDepths(this.bg);
      this.bgVector.removeMovieClip();
      this.fgVector.swapDepths(this.getNextHighestDepth());
      this.fgVector.removeMovieClip();
   }
   function attachClip(sym, name)
   {
      return this.midView.attachMovie(sym,name,this.midView.getNextHighestDepth());
   }
   function attachLow(sym, prefix)
   {
      return this.lowView.attachMovie(sym,prefix + this.lowView.getNextHighestDepth(),this.lowView.getNextHighestDepth());
   }
   function attachHigh(sym, prefix)
   {
      return this.highView.attachMovie(sym,prefix + this.highView.getNextHighestDepth(),this.highView.getNextHighestDepth());
   }
   function createClip()
   {
      return this.midView.createEmptyMovieClip("mc" + this.count++,this.midView.getNextHighestDepth());
   }
   function getXYDepth(x, y)
   {
      return (y * this.XMax + x) / 2000;
   }
   function makeBitmap(src, dest, maxWidth, maxHeight, trans)
   {
      var _loc9_ = Math.ceil(maxWidth / 2800);
      var _loc10_ = Math.ceil(maxHeight / 2800);
      var _loc4_ = Math.ceil(maxWidth / _loc9_);
      var _loc6_ = Math.ceil(maxHeight / _loc10_);
      var _loc7_;
      var _loc3_;
      var _loc5_ = new flash.geom.Matrix();
      var _loc2_ = 0;
      var _loc1_;
      var _loc0_;
      while(_loc2_ < _loc9_)
      {
         _loc1_ = 0;
         while(_loc1_ < _loc10_)
         {
            _loc7_ = dest["bm" + _loc2_ + "_" + _loc1_] = new flash.display.BitmapData(_loc4_,_loc6_,trans,0);
            _loc3_ = dest.createEmptyMovieClip("mc" + _loc2_ + "_" + _loc1_,_loc2_ + _loc1_ * _loc9_);
            _loc3_.attachBitmap(_loc7_,1,"never",true);
            _loc5_.tx = (- _loc2_) * _loc4_;
            _loc5_.ty = (- _loc1_) * _loc6_;
            _loc7_.draw(src,_loc5_);
            _loc3_._x = _loc2_ * _loc4_ - _loc2_;
            _loc3_._y = _loc1_ * _loc6_ - _loc1_;
            _loc1_ = _loc1_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function addDot(x, y)
   {
      if(this.dots == null)
      {
         this.dots = [];
      }
      var _loc2_ = this.highView.attachMovie("Dot","d" + this.highView.getNextHighestDepth(),this.highView.getNextHighestDepth());
      _loc2_._x = x;
      _loc2_._y = y;
      this.dots.push(_loc2_);
      if(this.dots.length > 10)
      {
         _loc2_ = MovieClip(this.dots.shift());
         _loc2_.removeMovieClip();
      }
   }
   function nextDepth(mc, d)
   {
      while(mc.getInstanceAtDepth(d = d + 1) != null)
      {
      }
      return d;
   }
   function getHitView()
   {
      return this.hits;
   }
   function getMidView()
   {
      return this.midView;
   }
   function getLocations()
   {
      return this.locations;
   }
   function getLowView()
   {
      return this.lowView;
   }
   function getHighView()
   {
      return this.highView;
   }
   function getBg()
   {
      return this.bg;
   }
}
