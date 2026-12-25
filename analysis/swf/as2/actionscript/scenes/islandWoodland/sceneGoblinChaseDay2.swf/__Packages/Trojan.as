class Trojan extends MovieClip
{
   var hit;
   var onEnterFrame;
   var parts;
   var wide;
   function Trojan()
   {
      super();
      this.parts = [];
      this.hit._visible = false;
      this.bitmapParts();
      this.wide = 0.4 * this._width;
   }
   function bitmapParts()
   {
      var _loc2_;
      var _loc3_;
      var _loc5_;
      var _loc4_ = new flash.geom.Matrix();
      for(var _loc6_ in this)
      {
         _loc2_ = this[_loc6_];
         if(typeof _loc2_ == "movieclip")
         {
            if(_loc2_ != this.hit)
            {
               if(_loc2_._rotation != 0)
               {
                  _loc3_ = _loc2_;
               }
               else
               {
                  _loc4_.tx = Math.ceil(_loc2_._width / 2);
                  _loc4_.ty = Math.ceil(_loc2_._height / 2);
                  _loc5_ = new flash.display.BitmapData(_loc2_._width,_loc2_._height,true,0);
                  _loc5_.draw(_loc2_,_loc4_);
                  _loc3_ = this.createEmptyMovieClip(_loc2_._name + "bit",this.getNextHighestDepth());
                  _loc3_.attachBitmap(_loc5_,1,null,true);
                  _loc3_._x = _loc2_._x - _loc4_.tx;
                  _loc3_._y = _loc2_._y - _loc4_.ty;
                  _loc3_.swapDepths(_loc2_);
                  _loc2_.removeMovieClip();
               }
               this.parts.push(_loc3_);
            }
         }
      }
   }
   function doBreak(ram)
   {
      var _loc3_;
      var _loc2_ = this.parts.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.parts[_loc2_];
         _loc3_.vx = 0.5 * ram.vx + 2 * Math.random();
         _loc3_.vy = 0;
         _loc2_ = _loc2_ - 1;
      }
      this.onEnterFrame = this.doDrop;
   }
   function doDrop()
   {
      var _loc2_;
      var _loc3_ = this.parts.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.parts[_loc3_];
         _loc2_._x += _loc2_.vx;
         _loc2_._y += _loc2_.vy;
         if(_loc2_._y + _loc2_._height / 2 >= -24)
         {
            if(Math.abs(_loc2_.vy) <= 1)
            {
               this.removePart(_loc3_);
            }
            else
            {
               _loc2_.vy *= -0.6;
               _loc2_.vx *= 0.8;
            }
         }
         else
         {
            _loc2_.vx *= 0.96;
            _loc2_.vy = 0.98 * (_loc2_.vy + 1);
         }
         _loc3_ = _loc3_ - 1;
      }
      if(this.parts.length == 0)
      {
         this._parent.panChar = this._parent.char;
         delete this.onEnterFrame;
      }
   }
   function removePart(i)
   {
      var _loc2_ = this.parts.length - 1;
      this.parts[i] = this.parts[_loc2_];
      this.parts.length = _loc2_;
   }
   function preBreak()
   {
      var _loc2_;
      var _loc3_ = this.parts.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.parts[_loc3_];
         _loc2_._x += 100 * Math.random();
         _loc2_._rotation = 60 * Math.random();
         _loc2_._y = -0.9 * _loc2_._height * Math.random() - 10;
         _loc3_ = _loc3_ - 1;
      }
   }
}
