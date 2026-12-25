class PlantGun extends MovieClip
{
   var fgClip;
   var nozzle;
   var onEnterFrame;
   var rev;
   var t;
   static var DEG_PER_RAD = 57.29577951308232;
   function PlantGun()
   {
      super();
   }
   function init(revers)
   {
      this.nozzle.bx = this.nozzle._x;
      this.t = Math.floor(60 * Math.random());
      this.rev = revers;
      this.makeBitmap();
      _root.camera.scene.bitmapArt(this.nozzle,true);
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
   function doStart()
   {
      this.onEnterFrame = this.aim;
   }
   function doFire()
   {
   }
   function pullBack()
   {
      this.nozzle._x -= 2;
      if(this.nozzle.bx - this.nozzle._x > 32)
      {
         this.onEnterFrame = this.fire;
      }
   }
   function fire()
   {
      this.nozzle._x += 8;
      if(this.nozzle._x > this.nozzle.bx)
      {
         _root.camera.scene.makeNut(this);
         this.nozzle._x = this.nozzle.bx;
         this.onEnterFrame = this.aim;
      }
   }
   function turnTo(r)
   {
      this.onEnterFrame = function()
      {
         this._rotation += (r - this._rotation) / 6;
         if(Math.abs(this._rotation - r) < 1)
         {
            this._rotation = r;
            delete this.onEnterFrame;
         }
      };
   }
   function aim()
   {
      if(++this.t >= 90 && _root.camera.scene.char._y - this._y < 600)
      {
         this.t = 0;
         this.onEnterFrame = this.pullBack;
         return undefined;
      }
      var _loc5_ = _root.camera.scene.char;
      var _loc7_ = _loc5_._x - this._x;
      var _loc6_ = _loc5_._y - 100 - this._y;
      var _loc4_ = Math.atan2(_loc6_,_loc7_);
      if(this.rev != true && Math.abs(_loc4_) > 0.9424777960769379)
      {
         return undefined;
      }
      if(this.rev == true && Math.abs(_loc4_) < 2.0943951023931953)
      {
         return undefined;
      }
      var _loc3_ = DEG_PER_RAD * _loc4_ - this._rotation;
      if(_loc3_ > 180)
      {
         _loc3_ -= 360;
      }
      else if(_loc3_ < -180)
      {
         _loc3_ += 360;
      }
      this._rotation += _loc3_ / 4;
   }
   function makeBitmap()
   {
      var _loc4_ = _root.camera.scene.scaleFactor;
      var _loc5_ = new flash.display.BitmapData(this.fgClip._width * _loc4_,this.fgClip._height * _loc4_,true,16777215);
      _loc5_.draw(this.fgClip,new flash.geom.Matrix(_loc4_,0,0,_loc4_,0,0));
      var _loc3_ = this.createEmptyMovieClip("bm_clip",1);
      _loc3_._x = this.fgClip._x;
      _loc3_._y = this.fgClip._y;
      _loc3_.attachBitmap(_loc5_,1,null,true);
      _loc3_._xscale = _loc3_._yscale /= _loc4_;
      this.fgClip._visible = false;
   }
}
