class Stem extends MovieClip
{
   var goalAngle;
   var onEnterFrame;
   var seg0;
   var segs;
   var time;
   static var TIME_INC = 0.1;
   static var ACC_FACTOR = 0.125;
   static var RAD_PER_DEG = 0.017453292519943295;
   var waveAmp = 20;
   function Stem()
   {
      super();
   }
   function setAmplitude(n)
   {
      this.waveAmp = n;
   }
   function init()
   {
      this.segs = [];
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_ = this.seg0;
      var _loc0_;
      while(this["seg" + _loc3_] != null)
      {
         _loc2_ = this.segs[_loc3_] = this["seg" + _loc3_];
         _loc2_.omega = 0;
         _loc2_.theta = 0;
         _loc2_.dx = _loc2_._x - _loc4_._x;
         _loc2_.dy = _loc2_._y - _loc4_._y;
         _loc4_ = _loc2_;
         _loc3_ = _loc3_ + 1;
      }
      this.bitmapSegs();
      this.time = 3.141592653589793 * Math.random();
   }
   function run()
   {
      var _loc10_ = this.segs.length;
      var _loc2_ = this.segs[0];
      this.time += TIME_INC;
      var _loc4_ = this.waveAmp * Math.sin(this.time);
      var _loc7_ = _loc4_ - _loc2_.theta;
      _loc2_._rotation = _loc2_.theta = _loc4_;
      var _loc6_ = 0;
      var _loc5_ = 0;
      var _loc9_ = _loc2_._x;
      var _loc8_ = _loc2_._y;
      var _loc3_ = 1;
      while(_loc3_ < _loc10_)
      {
         _loc2_ = this.segs[_loc3_];
         _loc2_.omega += ACC_FACTOR * (_loc7_ - _loc2_.omega);
         _loc2_.omega *= 0.98;
         _loc2_.theta += _loc2_.omega;
         if(_loc2_.theta > 180)
         {
            _loc2_.theta -= 360;
         }
         else if(_loc2_.theta < -180)
         {
            _loc2_.theta += 360;
         }
         _loc6_ = Math.cos(RAD_PER_DEG * _loc4_);
         _loc5_ = Math.sin(RAD_PER_DEG * _loc4_);
         _loc9_ += _loc2_.dx * _loc6_ - _loc2_.dy * _loc5_;
         _loc8_ += _loc2_.dx * _loc5_ + _loc2_.dy * _loc6_;
         _loc2_._x = _loc9_;
         _loc2_._y = _loc8_;
         _loc2_._rotation = _loc4_ + _loc2_.theta;
         _loc4_ = _loc2_._rotation;
         _loc7_ = _loc2_.omega;
         _loc3_ = _loc3_ + 1;
      }
   }
   function seekAngle(theta)
   {
      this.goalAngle = theta;
      this.onEnterFrame = this.doSeek;
   }
   function doSeek()
   {
      var _loc8_ = this.segs.length;
      var _loc2_;
      this.time += TIME_INC;
      var _loc5_ = 0;
      var _loc4_ = 0;
      var _loc7_ = 0;
      var _loc6_ = 0;
      var _loc3_ = 0;
      while(_loc3_ < _loc8_)
      {
         _loc2_ = this.segs[_loc3_];
         _loc2_.theta = _loc2_._rotation += (this.goalAngle - _loc2_._rotation) / 8;
         _loc5_ = Math.cos(RAD_PER_DEG * _loc2_.theta);
         _loc4_ = Math.sin(RAD_PER_DEG * _loc2_.theta);
         _loc7_ += _loc2_.dx * _loc5_ - _loc2_.dy * _loc4_;
         _loc6_ += _loc2_.dx * _loc4_ + _loc2_.dy * _loc5_;
         _loc2_._x = _loc7_;
         _loc2_._y = _loc6_;
         _loc3_ = _loc3_ + 1;
      }
   }
   function bitmapSegs()
   {
      var _loc4_;
      var _loc3_;
      var _loc7_;
      var _loc5_ = _root.camera.scene.scaleFactor;
      if(_loc5_ == null)
      {
         _loc5_ = 1;
      }
      var _loc6_ = 0;
      while(_loc6_ < this.segs.length)
      {
         _loc3_ = this.segs[_loc6_];
         _loc7_ = new flash.display.BitmapData(_loc5_ * _loc3_.vClip._width,_loc5_ * _loc3_.vClip._height,true,16777215);
         _loc7_.draw(_loc3_.vClip,new flash.geom.Matrix(_loc5_,0,0,_loc5_,0,0));
         _loc4_ = _loc3_.createEmptyMovieClip("bm_clip",1);
         _loc4_.attachBitmap(_loc7_,1,null,true);
         _loc4_._xscale = _loc4_._yscale /= _loc5_;
         _loc4_._x = _loc3_.vClip._x;
         _loc4_._y = _loc3_.vClip._y;
         _loc3_.vClip._visible = false;
         _loc6_ = _loc6_ + 1;
      }
   }
   function doStart()
   {
      this.onEnterFrame = this.run;
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
}
