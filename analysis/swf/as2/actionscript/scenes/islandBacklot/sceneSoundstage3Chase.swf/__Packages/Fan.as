class Fan extends MovieClip
{
   var bX;
   var blade;
   var bladeAmp;
   var bladeBaseX;
   var bladeBaseY;
   var bladeBitmap;
   var blades;
   var blur;
   var omega;
   var onEnterFrame;
   var rotor;
   var tX;
   var vector;
   function Fan()
   {
      super();
      this.omega = 0.2;
      this.blur = new flash.filters.BlurFilter(0,0);
      _root.convertToBitmap(this.rotor,true);
      this.rotor.swapDepths(500);
      _root.convertToBitmap(this.vector,true);
      this.vector.swapDepths(1000);
      this.bladeBaseY = this.rotor._y + this.rotor._width / 2;
      this.bladeBaseX = this.blade._x;
      this.bladeAmp = this.blade._y - this.bladeBaseY;
      this.initBlades();
      this.bX = this._x;
   }
   function moveIn()
   {
      this.tX = this.bX - 180;
      this.onEnterFrame = this.doMove;
   }
   function moveOut()
   {
      this.tX = this.bX;
      this.onEnterFrame = this.doMove;
   }
   function moveBlades()
   {
      var _loc2_;
      var _loc5_;
      var _loc3_;
      var _loc4_ = this.blades.length - 1;
      while(_loc4_ >= 0)
      {
         _loc2_ = this.blades[_loc4_];
         _loc2_.rad += this.omega;
         _loc5_ = Math.cos(_loc2_.rad);
         _loc3_ = Math.sin(_loc2_.rad);
         this.blur.blurY = 60 * this.omega * _loc3_ + 30 * this.omega;
         _loc2_.filters = [this.blur];
         _loc2_._y = this.bladeBaseY + this.bladeAmp * _loc5_;
         if(_loc3_ < 0)
         {
            _loc2_.swapDepths(499 + 20 * _loc3_);
         }
         else
         {
            _loc2_.swapDepths(501 + 20 * _loc3_);
         }
         _loc2_._yscale = 100 * _loc5_;
         _loc2_._alpha = 10 + 90 * Math.abs(_loc5_);
         _loc4_ = _loc4_ - 1;
      }
   }
   function doMove()
   {
      this._x += (this.tX - this._x) / 8;
      if(Math.abs(this.tX - this._x) < 1)
      {
         this._x = this.tX;
         if(this._x == this.bX)
         {
            delete this.onEnterFrame;
         }
      }
      this.moveBlades();
   }
   function initBlades()
   {
      this.makeBladeBitmap();
      this.blades = [];
      var _loc2_;
      var _loc4_;
      var _loc7_ = 8;
      var _loc8_ = 6.283185307179586 / _loc7_;
      var _loc6_;
      var _loc5_;
      var _loc3_ = 0;
      while(_loc3_ < _loc7_)
      {
         _loc2_ = this.createEmptyMovieClip("blade" + _loc3_,this.getNextHighestDepth());
         _loc4_ = _loc2_.createEmptyMovieClip("bm",1);
         _loc4_.attachBitmap(this.bladeBitmap,1,null,true);
         _loc4_._x = (- this.bladeBitmap.width) / 2;
         _loc4_._y = - this.bladeBitmap.height;
         _loc2_.rad = _loc3_ * _loc8_;
         _loc6_ = Math.cos(_loc2_.rad);
         _loc2_._x = this.bladeBaseX;
         _loc2_._y = this.bladeBaseY + this.bladeAmp * _loc6_;
         _loc5_ = Math.sin(_loc2_.rad);
         if(_loc5_ < 0)
         {
            _loc2_.swapDepths(499 + 20 * _loc5_);
         }
         else
         {
            _loc2_.swapDepths(501 + 20 * _loc5_);
         }
         _loc2_._yscale = 100 * _loc6_;
         _loc2_._alpha = 10 + 90 * Math.abs(_loc6_);
         this.blades.push(_loc2_);
         _loc3_ = _loc3_ + 1;
      }
   }
   function makeBladeBitmap()
   {
      var _loc2_ = new flash.display.BitmapData(this.blade._width,this.blade._height,true,0);
      _loc2_.draw(this.blade.vector);
      this.blade.swapDepths(this.getNextHighestDepth());
      this.blade.removeMovieClip();
      this.bladeBitmap = _loc2_;
   }
}
