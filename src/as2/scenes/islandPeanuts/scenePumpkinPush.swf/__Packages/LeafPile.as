class LeafPile extends Entity
{
   function LeafPile()
   {
      super();
   }
   function init()
   {
      this.leaves = [];
      var _loc2_ = undefined;
      for(var _loc3_ in this)
      {
         _loc2_ = this[_loc3_];
         if(typeof _loc2_ == "movieclip")
         {
            _loc2_.y0 = _loc2_._y;
            _loc2_.vx = _loc2_.vy = 0;
            this.leaves.push(_loc2_);
         }
      }
   }
   function doHit(p)
   {
      var _loc4_ = undefined;
      var _loc3_ = undefined;
      var _loc8_ = p._x - this._x;
      var _loc7_ = p._y - this._y;
      var _loc2_ = undefined;
      for(var _loc5_ = this.leaves.length - 1; _loc5_ >= 0; _loc5_--)
      {
         _loc2_ = this.leaves[_loc5_];
         _loc4_ = _loc2_._x - _loc8_;
         _loc3_ = _loc2_._y - _loc7_;
         if(_loc4_ * _loc4_ + _loc3_ * _loc3_ > 5000)
         {
         }
         else
         {
            if(Math.abs(_loc3_) > 2)
            {
               _loc2_.vx += 36 * p.vy / _loc3_;
            }
            if(Math.abs(_loc4_) > 10)
            {
               _loc2_.vy += -16 * Math.abs(p.vx / _loc4_);
            }
            _loc2_.onEnterFrame = this.float;
         }
      }
      return null;
   }
   function float()
   {
      var _loc2_ = this.vy;
      var _loc3_ = this.vx;
      if(this._y > 900)
      {
         delete this.onEnterFrame;
         this.vx = this.vy = 0;
         return;
      }
      _loc2_ = 0.8 * (_loc2_ + 1);
      _loc3_ *= 0.8;
      this._y += _loc2_;
      this._x += _loc3_;
      this.vx = _loc3_;
      this.vy = _loc2_;
   }
   function doBitmap()
   {
   }
}
