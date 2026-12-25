class FPS_View
{
   var cy;
   var view;
   var vy;
   var zmax;
   var maxDepth = 50000;
   var focus = -100;
   var count = 1;
   function FPS_View(v, ncy, nvy, mz)
   {
      this.view = v;
      this.cy = ncy;
      this.vy = nvy;
      this.zmax = mz;
      if(ncy == null)
      {
         this.cy = 0;
      }
      else
      {
         this.cy = ncy;
      }
   }
   function computeFocus(groundY)
   {
      var _loc2_ = groundY - this.vy;
      if(_loc2_ == 0)
      {
         return undefined;
      }
      this.focus = this.zmax * _loc2_ / (this.cy + _loc2_);
   }
   function display(e)
   {
      var _loc5_ = e.getClip();
      var _loc7_ = this.focus / (this.focus - e.z);
      if(isNaN(_loc7_))
      {
         _root.trc("Focus: " + this.focus);
         _root.trc("z: " + e.z);
         return undefined;
      }
      e.doDisplay((e.y - this.cy) * _loc7_ + this.vy,100 * _loc7_);
      var _loc4_ = Math.floor(this.maxDepth - e.z * 64);
      var _loc3_;
      do
      {
         _loc3_ = this.view.getInstanceAtDepth(_loc4_ = _loc4_ + 1);
      }
      while(_loc3_ != null && _loc3_ != _loc5_);
      _loc5_.swapDepths(_loc4_);
   }
   function initFromScreen(e, noScale)
   {
      var _loc3_ = e.getClip();
      var _loc2_;
      var _loc5_ = _loc3_._y - this.vy;
      if(_loc5_ == 0)
      {
         _loc2_ = this.zmax;
      }
      else
      {
         _loc2_ = this.focus * (1 + this.cy / _loc5_);
      }
      if(_loc2_ > this.zmax)
      {
         _loc2_ = this.zmax;
      }
      var _loc4_;
      if(noScale != true)
      {
         _loc4_ = this.focus / (this.focus - _loc2_);
         _loc3_.doScale(100 * _loc4_);
      }
      else
      {
         e.height *= 1 / _loc4_;
      }
      this.setDepth(_loc3_,_loc2_);
      e.setLoc(_loc3_._x,0,_loc2_);
   }
   function makeWorldClip(sym, yw, zw, scale)
   {
      var _loc2_;
      if(sym != null)
      {
         _loc2_ = this.view.createEmptyMovieClip("mc" + this.count++,this.view.getNextHighestDepth());
      }
      else
      {
         _loc2_ = this.view.attachMovie(sym,"mc" + this.count++,this.view.getNextHighestDepth());
      }
      var _loc3_ = this.focus / (this.focus - zw);
      _loc2_._y = (yw - this.cy) * _loc3_ + this.vy;
      if(scale == true)
      {
         _loc2_._xscale = _loc2_._yscale = 100 * _loc3_;
      }
      this.setDepth(_loc2_,zw);
      return _loc2_;
   }
   function getCameraY(ys)
   {
      return ys - this.vy;
   }
   function camToWorldY(yc, zw)
   {
      return yc * (this.focus - zw) / this.focus + this.cy;
   }
   function getWorldZ(ys, yw)
   {
      var _loc2_ = ys - this.vy;
      if(_loc2_ == 0)
      {
         return 0;
      }
      return this.focus * (1 + (this.cy - yw) / _loc2_);
   }
   function setDepth(clip, zw)
   {
      var _loc3_ = Math.floor(this.maxDepth - zw * 64);
      var _loc2_;
      do
      {
         _loc2_ = this.view.getInstanceAtDepth(_loc3_ = _loc3_ + 1);
      }
      while(_loc2_ != null && _loc2_ != clip);
      clip.swapDepths(_loc3_);
   }
   function getWorldY(ys, zw)
   {
      return (ys - this.vy) * (this.focus - zw) / this.focus + this.cy;
   }
   function getScale(z)
   {
      return this.focus / (this.focus - z);
   }
   function getFocus()
   {
      return this.focus;
   }
}
