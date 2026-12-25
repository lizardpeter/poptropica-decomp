function makeForeground(source_mc, base, bg, rightLim, downLim)
{
   if(!base)
   {
      base = camera.scene;
   }
   if(!source_mc)
   {
      source_mc = base.fgVector;
   }
   if(!fg)
   {
      fg = base.fg;
   }
   if(!rightLim)
   {
      rightLim = base.rightLimit;
   }
   if(!downLim)
   {
      downLim = base.downLimit;
   }
   makeBitmap(source_mc, base, fg, rightLim, downLim, true, 16777215);
}
function makeBackground(source_mc, base, bg, rightLim, downLim) /*: 6 2 1 4 3 5 */
{
   if(!base)
   {
      base = camera.scene;
   }
   if(!source_mc)
   {
      source_mc = base.bgVector;
   }
   if(!bg)
   {
      bg = base.bg;
   }
   if(!rightLim)
   {
      rightLim = base.rightLimit;
   }
   if(!downLim)
   {
      downLim = base.downLimit;
   }
   makeBitmap(source_mc, base, bg, rightLim, downLim, true, 16777215);
}
function makeBackdrop(source_mc, base, bd, rightLim, downLim) /*: 7 3 2 5 4 6 */
{
   if(!base)
   {
      base = camera.scene;
   }
   if(!source_mc)
   {
      source_mc = base.bdVector;
   }
   if(!bd)
   {
      bd = base.bd;
   }
   if(!rightLim)
   {
      rightLim = base.rightLimit;
   }
   if(!downLim)
   {
      downLim = base.downLimit;
   }
   makeBitmap(source_mc, base, bd, rightLim, downLim, false, 4294967295.0, _root.bdScale);
}
function makeBitmap(source_mc, base, cont, mc_width, mc_height, transparent, fill, scale) /*: 18 10 12 14 17 16 11 13 15 */
{
   if(!scale)
   {
      scale = 1;
   }
   var _loc8_ = Math.ceil(mc_width / 2800);
   var _loc9_ = Math.ceil(mc_height / 2800);
   var _loc5_ = Math.ceil(mc_width / _loc8_);
   var _loc6_ = Math.ceil(mc_height / _loc9_);
   var _loc4_ = new flash.geom.Matrix();
   _loc4_.scale(scale, scale);
   var _loc7_ = undefined;
   var _loc3_ = undefined;
   for(var _loc2_ = 0; _loc2_ < _loc8_; _loc2_++)
   {
      for(_loc1_ = 0; _loc1_ < _loc9_; _loc1_++)
      {
         _loc7_ = base["bm" + _loc2_ + "_" + _loc1_] = new flash.display.BitmapData(_loc5_, _loc6_, transparent, fill);
         _loc3_ = cont.createEmptyMovieClip("mc" + _loc2_ + "_" + _loc1_, _loc2_ + _loc1_ * _loc8_);
         _loc3_.attachBitmap(_loc7_, 1);
         _loc4_.tx = -_loc2_ * _loc5_;
         _loc4_.ty = -_loc1_ * _loc6_;
         _loc7_.draw(source_mc, _loc4_);
         _loc3_._x = _loc2_ * _loc5_ - _loc2_;
         _loc3_._y = _loc1_ * _loc6_ - _loc1_;
      }
   }
   source_mc._visible = false;
}
makeBitmap(this.bgVector, this, this.bgBitmap, 9500, 10000, false, 4294967295.0);
