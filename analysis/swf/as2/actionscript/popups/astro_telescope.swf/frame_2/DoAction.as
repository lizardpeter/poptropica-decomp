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
   makeBitmap(source_mc,base,fg,rightLim,downLim,true,16777215);
}
function makeBackground(source_mc, base, bg, rightLim, downLim)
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
   makeBitmap(source_mc,base,bg,rightLim,downLim,true,16777215);
}
function makeBackdrop(source_mc, base, bd, rightLim, downLim)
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
   makeBitmap(source_mc,base,bd,rightLim,downLim,false,4294967295,_root.bdScale);
}
function makeBitmap(source_mc, base, cont, mc_width, mc_height, transparent, fill, scale)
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
   _loc4_.scale(scale,scale);
   var _loc7_;
   var _loc3_;
   var _loc2_ = 0;
   var _loc1_;
   var _loc0_;
   while(_loc2_ < _loc8_)
   {
      _loc1_ = 0;
      while(_loc1_ < _loc9_)
      {
         _loc7_ = base["bm" + _loc2_ + "_" + _loc1_] = new flash.display.BitmapData(_loc5_,_loc6_,transparent,fill);
         _loc3_ = cont.createEmptyMovieClip("mc" + _loc2_ + "_" + _loc1_,_loc2_ + _loc1_ * _loc8_);
         _loc3_.attachBitmap(_loc7_,1);
         _loc4_.tx = (- _loc2_) * _loc5_;
         _loc4_.ty = (- _loc1_) * _loc6_;
         _loc7_.draw(source_mc,_loc4_);
         _loc3_._x = _loc2_ * _loc5_ - _loc2_;
         _loc3_._y = _loc1_ * _loc6_ - _loc1_;
         _loc1_ = _loc1_ + 1;
      }
      _loc2_ = _loc2_ + 1;
   }
   source_mc._visible = false;
}
function initSatellites()
{
   var _loc3_ = 1000;
   var _loc2_ = 0;
   var _loc1_;
   while(_loc2_ < 30)
   {
      _loc1_ = scene.attachMovie("satellite","satellite" + SATDEPTHS,SATDEPTHS++);
      _loc1_._rotation = Math.random() * 180;
      _loc1_._xscale = _loc1_._yscale = Math.random() * 30 + 10;
      _loc1_.x = scene.Moon._x;
      _loc1_.y = scene.Moon._y;
      _loc1_.a = Math.random() * _loc3_;
      _loc1_.b = Math.sqrt(_loc3_ * _loc3_ - _loc1_.a * _loc1_.a);
      _loc1_.alph = Math.random() * 3.141592653589793 * 2;
      _loc1_.incr = Math.random() * 0.01 + 0.01;
      _loc1_.ang = 180 / (10 * _loc2_ + 1) * 3.141592653589793;
      _loc1_.angV = Math.random() * 0.5 - 1;
      _loc1_.onEnterFrame = satelliteEnterFrame;
      _loc2_ = _loc2_ + 1;
   }
}
function satelliteEnterFrame()
{
   var _loc2_ = this.alph;
   this.alph += this.incr;
   if(this.alph > PI2)
   {
      this.alph -= PI2;
   }
   var _loc8_;
   if(this.a < this.b)
   {
      if(this.alph > 1.5707963267948966 && _loc2_ <= 1.5707963267948966)
      {
         _loc8_ = this.getDepth();
         this.swapDepths(_loc8_ - 100);
      }
      else if(this.alph > 4.71238898038469 && _loc2_ <= 4.71238898038469)
      {
         _loc8_ = this.getDepth();
         this.swapDepths(_loc8_ + 100);
      }
   }
   else if(this.alph > 3.141592653589793 && _loc2_ <= 3.141592653589793)
   {
      _loc8_ = this.getDepth();
      this.swapDepths(_loc8_ - 100);
   }
   else if(this.alph < 3.141592653589793 && _loc2_ >= 3.141592653589793)
   {
      _loc8_ = this.getDepth();
      this.swapDepths(_loc8_ + 100);
   }
   this._rotation += this.angV;
   var _loc7_ = (- this.ang) * 3.141592653589793;
   var _loc6_ = Math.sin(_loc7_);
   var _loc4_ = Math.cos(_loc7_);
   var _loc3_ = Math.sin(this.alph);
   var _loc5_ = Math.cos(this.alph);
   this._x = this.x + (this.a * _loc5_ * _loc4_ - this.b * _loc3_ * _loc6_);
   this._y = this.y + (this.a * _loc5_ * _loc6_ + this.b * _loc3_ * _loc4_);
}
say._visible = false;
midX = stageWidth / 2;
midY = stageHeight / 2;
char = _root.camera.scene.char;
onEnterFrame = function()
{
   scene._x += - Math.round((_xmouse - midX) / 10);
   scene._y += - Math.round((_ymouse - midY) / 10);
   if(scene._x > 100)
   {
      scene._x = 100;
   }
   else if(scene._x < -2600 + stageWidth)
   {
      scene._x = -2600 + stageWidth;
   }
   if(scene._y > 0)
   {
      scene._y = 0;
   }
   else if(scene._y < -2600 + stageHeight)
   {
      scene._y = -2600 + stageHeight;
   }
};
var MOONDEPTH = 1000;
var SATDEPTHS = 1001;
scene.Moon.swapDepths(MOONDEPTH);
initSatellites();
var PI2 = 6.283185307179586;
