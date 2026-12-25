class PixClip
{
   var active;
   var bm;
   var dest;
   var mat;
   var scale;
   var src;
   var tx;
   var ty;
   var lockPos = false;
   function PixClip(sClip, dClip, pixSize, maxW, maxH, trans, dx, dy)
   {
      if(dx == null)
      {
         this.tx = 0;
      }
      else
      {
         this.tx = dx;
      }
      if(dy == null)
      {
         this.ty = 0;
      }
      else
      {
         this.ty = dy;
      }
      if(maxW == null)
      {
         maxW = sClip._width;
      }
      if(maxH == null)
      {
         maxH = sClip._height;
      }
      if(trans == null)
      {
         trans = true;
      }
      this.src = sClip;
      this.dest = dClip;
      this.src._visible = false;
      this.scale = 1 / pixSize;
      var _loc2_ = this.scale * sClip._yscale / 100;
      this.bm = new flash.display.BitmapData(maxW * this.scale,maxH * this.scale,trans,0);
      this.dest.attachBitmap(this.bm,this.dest.getNextHighestDepth());
      this.mat = new flash.geom.Matrix(_loc2_,0,0,_loc2_,this.scale * this.tx,this.scale * this.ty);
      this.update();
   }
   function updatePos()
   {
      this.dest._x = this.src._x - this.tx;
      this.dest._y = this.src._y - this.ty;
   }
   function update()
   {
      this.dest._visible = true;
      if(!this.lockPos)
      {
         this.dest._x = this.src._x - this.tx;
         this.dest._y = this.src._y - this.ty;
      }
      var _loc2_ = this.scale * this.src._yscale / 100;
      this.mat.a = this.scale * this.src._xscale / 100;
      this.mat.d = _loc2_;
      this.mat.tx = this.scale * this.tx;
      this.mat.ty = this.scale * this.ty;
      this.dest._xscale = this.dest._yscale = 1 / this.scale * 100;
      this.bm.fillRect(this.bm.rectangle,0);
      this.bm.draw(this.src,this.mat);
      this.dest.swapDepths(this.src);
   }
   function hide()
   {
      this.dest._visible = false;
   }
   function show()
   {
      this.dest._visible = true;
   }
   function setActive(b)
   {
      this.active = b;
      if(b)
      {
         this.dest._visible = true;
      }
      else
      {
         this.dest._visible = false;
      }
   }
   function doDelete()
   {
      this.dest.removeMovieClip();
      this.bm.dispose();
   }
   function setLock(b)
   {
      this.lockPos = b;
   }
   function getSrc()
   {
      return this.src;
   }
   function getDest()
   {
      return this.dest;
   }
}
