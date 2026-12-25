class Flotsam extends MovieClip
{
   var bitmaps;
   var bits;
   var panMgr;
   var timer;
   var floatSpeed = 8;
   function Flotsam()
   {
      super();
   }
   function init(pMgr)
   {
      this.panMgr = pMgr;
      this.timer = 0;
      this.bits = [];
      this.initBitmaps();
   }
   function doUpdate()
   {
      if(Math.random() < 0.02)
      {
         this.makeBit();
      }
      var _loc2_;
      var _loc3_ = this.bits.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.bits[_loc3_];
         _loc2_.t += 0.1;
         _loc2_._y = _loc2_.baseY + 4 * Math.sin(_loc2_.t);
         _loc2_.myMask._x = _loc2_._x += this.floatSpeed;
         if(_loc2_._x > this.panMgr.viewMax)
         {
            this.removeBit(_loc2_,_loc3_);
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   function makeBit()
   {
      var _loc4_ = this.getNextHighestDepth();
      var _loc2_ = this.createEmptyMovieClip("bit" + _loc4_,_loc4_);
      _loc2_.attachBitmap(this.bitmaps[Math.floor(Math.random() * this.bitmaps.length - 1)],1,null,true);
      _loc2_._x = this.panMgr.viewMin - _loc2_._width - 20;
      _loc2_._y = _loc2_.baseY = (- _loc2_._height) / 2 + 26 * Math.random();
      _loc2_.t = 6.283185307179586 * Math.random();
      _loc2_.swapDepths(Math.floor(100 + _loc2_._y));
      _loc4_ = this.getNextHighestDepth();
      var _loc3_ = this.createEmptyMovieClip("msk" + _loc4_,_loc4_);
      _loc3_.beginFill(0,100);
      _loc3_.moveTo(-4,0);
      _loc3_.lineTo(_loc2_._width + 4,0);
      _loc3_.lineTo(_loc2_._width + 4,_loc2_._height / 2 + 6);
      _loc3_.lineTo(-4,_loc2_._height / 2 + 6);
      _loc3_.endFill();
      _loc3_._x = _loc2_._x;
      _loc3_._y = _loc2_._y - 6;
      _loc2_.myMask = _loc3_;
      _loc2_.setMask(_loc3_);
      this.bits.push(_loc2_);
   }
   function initBitmaps()
   {
      var _loc4_;
      var _loc2_ = this.attachMovie("ChocoBit","tmpbit",1);
      _loc2_.stop();
      this.bitmaps = [];
      var _loc3_ = _loc2_._totalframes;
      while(_loc3_ >= 1)
      {
         _loc4_ = new flash.display.BitmapData(_loc2_._width,_loc2_._height,true,0);
         _loc4_.draw(_loc2_);
         this.bitmaps.push(_loc4_);
         _loc2_.nextFrame();
         _loc3_ = _loc3_ - 1;
      }
      _loc2_.removeMovieClip();
   }
   function removeBit(mc, i)
   {
      mc.myMask.removeMovieClip();
      mc.removeMovieClip();
      this.bits[i] = this.bits[this.bits.length - 1];
      this.bits.pop();
   }
}
