class Pixer
{
   var pixList;
   var pixSize;
   var scale;
   function Pixer(pSize)
   {
      this.pixSize = pSize;
      this.scale = 1 / pSize;
      this.pixList = [];
   }
   function pixelate(src, dest, trans, w, h, dx, dy, replace)
   {
      var _loc4_ = new flash.geom.Matrix(this.scale * (src._xscale / 100),0,0,this.scale * (src._yscale / 100),0,0);
      if(dx != null)
      {
         _loc4_.tx = dx * this.scale;
      }
      else
      {
         _loc4_.tx = 0;
      }
      if(dy != null)
      {
         _loc4_.ty = dy * this.scale;
      }
      else
      {
         _loc4_.ty = 0;
      }
      if(w == null)
      {
         w = src._width;
      }
      if(h == null)
      {
         h = src._height;
      }
      src._visible = false;
      var _loc5_ = new flash.display.BitmapData(w * this.scale,h * this.scale,trans,0);
      _loc5_.draw(src,_loc4_);
      dest.attachBitmap(_loc5_,dest.getNextHighestDepth());
      dest._xscale = dest._yscale = 100 * this.pixSize;
      dest.bm = _loc5_;
      if(replace == true)
      {
         dest.swapDepths(src);
         dest._x = src._x - dx;
         dest._y = src._y - dy;
         src.removeMovieClip();
      }
   }
   function getPixmap(src, trans, dx, dy)
   {
      var _loc2_ = new flash.geom.Matrix(this.scale * (src._xscale / 100),0,0,this.scale * (src._yscale / 100),0,0);
      if(dx != null)
      {
         _loc2_.tx = dx * this.scale;
      }
      else
      {
         _loc2_.tx = 0;
      }
      if(dy != null)
      {
         _loc2_.ty = dy * this.scale;
      }
      else
      {
         _loc2_.ty = 0;
      }
      var _loc4_ = new flash.display.BitmapData(src._width * _loc2_.a,src._height * _loc2_.d,trans,0);
      _loc4_.draw(src,_loc2_);
      _loc2_.a = 1 / _loc2_.a;
      _loc2_.d = 1 / _loc2_.d;
      _loc2_.tx = _loc2_.ty = 0;
      var _loc5_ = new flash.display.BitmapData(src._width,src._height,trans,0);
      _loc5_.draw(_loc4_,_loc2_);
      return _loc5_;
   }
   function addList(src, dest, trans, w, h, dx, dy)
   {
      var _loc2_ = new flash.geom.Matrix(this.scale,0,0,this.scale,0,0);
      if(dx != null)
      {
         _loc2_.tx = dx * this.scale;
      }
      if(dy != null)
      {
         _loc2_.ty = dy * this.scale;
      }
      if(w == null)
      {
         w = src._width;
      }
      if(h == null)
      {
         h = src._height;
      }
      src._visible = false;
      var _loc5_ = new flash.display.BitmapData(w * this.scale,h * this.scale,trans,0);
      _loc5_.draw(src,_loc2_);
      dest.attachBitmap(_loc5_,dest.getNextHighestDepth());
      dest._xscale = dest._yscale = 100 * this.pixSize;
      this.pixList.push({bm:_loc5_,src:src,dest:dest,mat:_loc2_});
   }
   function changeSrc(oldSrc, newSrc)
   {
      var _loc3_;
      var _loc2_ = this.pixList.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.pixList[_loc2_].src == oldSrc)
         {
            _loc3_ = this.pixList[_loc2_];
            _loc3_.src = newSrc;
            _loc3_.bm.draw(newSrc,_loc3_.mat);
            newSrc._visible = false;
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function removeList(src)
   {
      var _loc2_ = this.pixList.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.pixList[_loc2_].src == src)
         {
            this.pixList[_loc2_].bm.dispose();
            this.pixList[_loc2_] = this.pixList[this.pixList.length - 1];
            this.pixList.pop();
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function clearList()
   {
      var _loc2_ = this.pixList.length - 1;
      while(_loc2_ >= 0)
      {
         this.pixList[_loc2_].bm.dispose();
         _loc2_ = _loc2_ - 1;
      }
      this.pixList.length = 0;
   }
   function update()
   {
      var _loc6_;
      var _loc4_;
      var _loc5_;
      var _loc2_;
      var _loc3_ = this.pixList.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.pixList[_loc3_];
         _loc4_ = _loc2_.src;
         _loc5_ = _loc2_.dest;
         _loc5_._x = _loc4_._x;
         _loc5_._y = _loc4_._y;
         _loc2_.bm.draw(_loc4_,_loc2_.mat);
         _loc3_ = _loc3_ - 1;
      }
   }
}
